import {
  Controller,
  Post,
  Get,
  Delete,
  Param,
  Body,
  UseInterceptors,
  UploadedFile,
  BadRequestException,
  Res,
  Query,
} from '@nestjs/common';
import { FileInterceptor } from '@nestjs/platform-express';
import type { Response } from 'express';
import { StorageService } from './storage.service';

interface MulterFile {
  fieldname: string;
  originalname: string;
  encoding: string;
  mimetype: string;
  size: number;
  buffer: Buffer;
  destination: string;
  filename: string;
  path: string;
}

@Controller('api/v1/storage')
export class StorageController {
  constructor(private readonly storageService: StorageService) {}

  @Post('upload/:bucket')
  @UseInterceptors(FileInterceptor('file'))
  async uploadFile(
    @Param('bucket') bucket: string,
    @UploadedFile() file: MulterFile,
    @Body('metadata') metadata?: string,
  ) {
    if (!file) {
      throw new BadRequestException('No file provided');
    }

    const parsedMetadata = metadata ? JSON.parse(metadata) : {};
    const fileName = file.originalname;

    const result = await this.storageService.uploadFile({
      bucket,
      fileName,
      file: file,
      metadata: parsedMetadata,
    });

    return {
      success: true,
      data: result,
      message: 'File uploaded successfully',
    };
  }

  @Post('upload/:bucket/:filename')
  @UseInterceptors(FileInterceptor('file'))
  async uploadFileWithName(
    @Param('bucket') bucket: string,
    @Param('filename') fileName: string,
    @UploadedFile() file: MulterFile,
    @Body('metadata') metadata?: string,
  ) {
    if (!file) {
      throw new BadRequestException('No file provided');
    }

    const parsedMetadata = metadata ? JSON.parse(metadata) : {};

    const result = await this.storageService.uploadFile({
      bucket,
      fileName,
      file: file,
      metadata: parsedMetadata,
    });

    return {
      success: true,
      data: result,
      message: 'File uploaded successfully',
    };
  }

  @Get('download/:bucket/:filename')
  async downloadFile(
    @Param('bucket') bucket: string,
    @Param('filename') fileName: string,
    @Res() res: Response,
  ) {
    const stream = await this.storageService.downloadFile(bucket, fileName);
    res.setHeader(
      'Content-Disposition',
      'attachment; filename="' + fileName + '"',
    );
    stream.pipe(res);
  }

  @Get('url/:bucket/:filename')
  async getFileUrl(
    @Param('bucket') bucket: string,
    @Param('filename') fileName: string,
    @Query('expiry') expiry?: string,
  ) {
    const expirySeconds = expiry ? parseInt(expiry, 10) : undefined;
    const url = await this.storageService.getFileUrl(
      bucket,
      fileName,
      expirySeconds,
    );
    return {
      success: true,
      data: { url, expiresIn: expirySeconds || 3600 },
    };
  }

  @Get('list/:bucket')
  async listFiles(
    @Param('bucket') bucket: string,
    @Query('prefix') prefix?: string,
  ) {
    const files = await this.storageService.listFiles(bucket, prefix);
    return {
      success: true,
      data: files,
      count: files.length,
    };
  }

  @Delete('delete/:bucket/:filename')
  async deleteFile(
    @Param('bucket') bucket: string,
    @Param('filename') fileName: string,
  ) {
    await this.storageService.deleteFile(bucket, fileName);
    return {
      success: true,
      message: 'File ' + fileName + ' deleted successfully',
    };
  }

  @Get('exists/:bucket/:filename')
  async fileExists(
    @Param('bucket') bucket: string,
    @Param('filename') fileName: string,
  ) {
    const exists = await this.storageService.fileExists(bucket, fileName);
    return {
      success: true,
      data: { exists },
    };
  }

  @Get('metadata/:bucket/:filename')
  async getFileMetadata(
    @Param('bucket') bucket: string,
    @Param('filename') fileName: string,
  ) {
    const metadata = await this.storageService.getFileMetadata(
      bucket,
      fileName,
    );
    return {
      success: true,
      data: metadata,
    };
  }

  @Get('test')
  test() {
    return { message: 'Storage is working!' };
  }
}
