import { Controller, Get, Post, Delete, Param, UseInterceptors, UploadedFile, Res, BadRequestException } from '@nestjs/common';
import { FileInterceptor } from '@nestjs/platform-express';
import * as Minio from 'minio';

@Controller()
export class AppController {
  private minioClient: Minio.Client;

  constructor() {
    try {
      this.minioClient = new Minio.Client({
        endPoint: 'localhost',
        port: 9000,
        accessKey: 'admin',
        secretKey: 'StrongPassword123',
        useSSL: false,
      });
      console.log('✅ MinIO client initialized successfully');
    } catch (error) {
      console.error('❌ MinIO client initialization failed:', error.message);
    }
  }

  @Get()
  getHello(): string {
    return 'AIONEX API Gateway';
  }

  @Get('api/v1/health')
  getHealth() {
    return { status: 'ok', service: 'AIONEX API', version: '1.0.0' };
  }

  @Get('test')
  test() {
    return { message: 'Test route is working!' };
  }

  @Get('api/v1/storage/test')
  testStorage() {
    return { message: 'Storage is working!' };
  }

  @Post('api/v1/storage/upload/:bucket')
  @UseInterceptors(FileInterceptor('file'))
  async uploadFile(@Param('bucket') bucket: string, @UploadedFile() file: any) {
    if (!file) throw new BadRequestException('No file provided');
    try {
      console.log('Uploading to bucket:', bucket);
      console.log('File:', file.originalname, file.size);
      
      const exists = await this.minioClient.bucketExists(bucket);
      if (!exists) {
        await this.minioClient.makeBucket(bucket);
        console.log('Bucket created:', bucket);
      }
      
      await this.minioClient.putObject(bucket, file.originalname, file.buffer, file.size, { 'Content-Type': file.mimetype });
      const url = await this.minioClient.presignedGetObject(bucket, file.originalname, 3600);
      
      return { success: true, data: { name: file.originalname, size: file.size, bucket, url }, message: 'Uploaded' };
    } catch (error) {
      console.error('Upload error:', error);
      throw new BadRequestException('Upload failed: ' + error.message);
    }
  }

  @Get('api/v1/storage/list/:bucket')
  async listFiles(@Param('bucket') bucket: string) {
    try {
      console.log('Listing files in bucket:', bucket);
      const files: any[] = [];
      const stream = this.minioClient.listObjects(bucket, '', true);
      for await (const obj of stream) {
        if (obj.name) {
          const url = await this.minioClient.presignedGetObject(bucket, obj.name, 3600);
          files.push({ name: obj.name, size: obj.size, lastModified: obj.lastModified, url });
        }
      }
      return { success: true, data: files, count: files.length };
    } catch (error) {
      console.error('List error:', error);
      throw new BadRequestException('List failed: ' + error.message);
    }
  }

  @Get('api/v1/storage/url/:bucket/:filename')
  async getFileUrl(@Param('bucket') bucket: string, @Param('filename') filename: string) {
    try {
      const url = await this.minioClient.presignedGetObject(bucket, filename, 3600);
      return { success: true, data: { url, expiresIn: 3600 } };
    } catch (error) {
      console.error('URL error:', error);
      throw new BadRequestException('URL generation failed: ' + error.message);
    }
  }

  @Get('api/v1/storage/download/:bucket/:filename')
  async downloadFile(@Param('bucket') bucket: string, @Param('filename') filename: string, @Res() res: any) {
    try {
      const stream = await this.minioClient.getObject(bucket, filename);
      res.setHeader('Content-Disposition', 'attachment; filename="' + filename + '"');
      stream.pipe(res);
    } catch (error) {
      console.error('Download error:', error);
      throw new BadRequestException('Download failed: ' + error.message);
    }
  }

  @Delete('api/v1/storage/delete/:bucket/:filename')
  async deleteFile(@Param('bucket') bucket: string, @Param('filename') filename: string) {
    try {
      await this.minioClient.removeObject(bucket, filename);
      return { success: true, message: 'File ' + filename + ' deleted' };
    } catch (error) {
      console.error('Delete error:', error);
      throw new BadRequestException('Delete failed: ' + error.message);
    }
  }

  @Get('api/v1/storage/exists/:bucket/:filename')
  async fileExists(@Param('bucket') bucket: string, @Param('filename') filename: string) {
    try {
      await this.minioClient.statObject(bucket, filename);
      return { success: true, data: { exists: true } };
    } catch {
      return { success: true, data: { exists: false } };
    }
  }
}
