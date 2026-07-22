import {
  Controller,
  Get,
  Post,
  Delete,
  Param,
  UseInterceptors,
  UploadedFile,
  Res,
  BadRequestException,
} from '@nestjs/common';
import { FileInterceptor } from '@nestjs/platform-express';
import * as Minio from 'minio';

// Debug: Log MinIO config
console.log('=== DEBUG: MinIO Config from environment ===');
console.log('MINIO_ENDPOINT:', process.env.MINIO_ENDPOINT);
console.log('MINIO_PORT:', process.env.MINIO_PORT);
console.log('MINIO_ACCESS_KEY:', process.env.MINIO_ACCESS_KEY);
console.log('MINIO_SECRET_KEY:', process.env.MINIO_SECRET_KEY);
console.log('MINIO_USE_SSL:', process.env.MINIO_USE_SSL);
console.log('===========================================');

@Controller()
export class AppController {
  private minioClient: Minio.Client;

  constructor() {
    const endPoint = process.env.MINIO_ENDPOINT || 'localhost';
    const port = parseInt(process.env.MINIO_PORT || '9000');
    const accessKey = process.env.MINIO_ACCESS_KEY || 'admin';
    const secretKey = process.env.MINIO_SECRET_KEY || 'StrongPassword123';
    const useSSL = process.env.MINIO_USE_SSL === 'true';

    console.log('=== DEBUG: Creating MinIO Client ===');
    console.log('endPoint:', endPoint);
    console.log('port:', port);
    console.log('accessKey:', accessKey);
    console.log('secretKey:', secretKey);
    console.log('useSSL:', useSSL);
    console.log('===================================');

    this.minioClient = new Minio.Client({
      endPoint,
      port,
      accessKey,
      secretKey,
      useSSL,
    });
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
      console.log('=== DEBUG: Uploading file ===');
      console.log('bucket:', bucket);
      console.log('file:', file.originalname);

      const exists = await this.minioClient.bucketExists(bucket);
      if (!exists) {
        await this.minioClient.makeBucket(bucket);
      }
      await this.minioClient.putObject(
        bucket,
        file.originalname,
        file.buffer,
        file.size,
        { 'Content-Type': file.mimetype },
      );
      const url = await this.minioClient.presignedGetObject(
        bucket,
        file.originalname,
        3600,
      );
      return {
        success: true,
        data: { name: file.originalname, size: file.size, bucket, url },
        message: 'Uploaded',
      };
    } catch (error) {
      console.error('=== DEBUG: Upload error ===', error);
      throw new BadRequestException('Upload failed: ' + error.message);
    }
  }

  @Get('api/v1/storage/list/:bucket')
  async listFiles(@Param('bucket') bucket: string) {
    try {
      const files: any[] = [];
      const stream = this.minioClient.listObjects(bucket, '', true);
      for await (const obj of stream) {
        if (obj.name) {
          const url = await this.minioClient.presignedGetObject(
            bucket,
            obj.name,
            3600,
          );
          files.push({
            name: obj.name,
            size: obj.size,
            lastModified: obj.lastModified,
            url,
          });
        }
      }
      return { success: true, data: files, count: files.length };
    } catch (error) {
      throw new BadRequestException('List failed: ' + error.message);
    }
  }

  @Get('api/v1/storage/url/:bucket/:filename')
  async getFileUrl(
    @Param('bucket') bucket: string,
    @Param('filename') filename: string,
  ) {
    try {
      const url = await this.minioClient.presignedGetObject(
        bucket,
        filename,
        3600,
      );
      return { success: true, data: { url, expiresIn: 3600 } };
    } catch (error) {
      throw new BadRequestException('URL generation failed: ' + error.message);
    }
  }

  @Get('api/v1/storage/download/:bucket/:filename')
  async downloadFile(
    @Param('bucket') bucket: string,
    @Param('filename') filename: string,
    @Res() res: any,
  ) {
    try {
      const stream = await this.minioClient.getObject(bucket, filename);
      res.setHeader(
        'Content-Disposition',
        'attachment; filename="' + filename + '"',
      );
      stream.pipe(res);
    } catch (error) {
      throw new BadRequestException('Download failed: ' + error.message);
    }
  }

  @Delete('api/v1/storage/delete/:bucket/:filename')
  async deleteFile(
    @Param('bucket') bucket: string,
    @Param('filename') filename: string,
  ) {
    try {
      await this.minioClient.removeObject(bucket, filename);
      return { success: true, message: 'File ' + filename + ' deleted' };
    } catch (error) {
      throw new BadRequestException('Delete failed: ' + error.message);
    }
  }

  @Get('api/v1/storage/exists/:bucket/:filename')
  async fileExists(
    @Param('bucket') bucket: string,
    @Param('filename') filename: string,
  ) {
    try {
      await this.minioClient.statObject(bucket, filename);
      return { success: true, data: { exists: true } };
    } catch {
      return { success: true, data: { exists: false } };
    }
  }
}
