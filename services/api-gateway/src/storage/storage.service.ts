import {
  Injectable,
  Logger,
  BadRequestException,
  NotFoundException,
} from '@nestjs/common';
import { ConfigService } from '@nestjs/config';
import * as Minio from 'minio';
import { Readable } from 'stream';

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

export interface UploadFileOptions {
  bucket: string;
  fileName: string;
  file: MulterFile;
  metadata?: Record<string, string>;
}

export interface UploadBufferOptions {
  bucket: string;
  fileName: string;
  buffer: Buffer;
  mimeType: string;
  metadata?: Record<string, string>;
}

export interface FileInfo {
  name: string;
  size: number;
  etag: string;
  lastModified: Date;
  metadata: Record<string, string>;
  url: string;
}

@Injectable()
export class StorageService {
  private readonly logger = new Logger(StorageService.name);
  private readonly minioClient: Minio.Client;
  private readonly buckets: Record<string, string>;

  constructor(private configService: ConfigService) {
    // Get MinIO config from environment
    const endPoint = this.configService.get<string>(
      'MINIO_ENDPOINT',
      'localhost',
    );
    const port = this.configService.get<number>('MINIO_PORT', 9000);
    const accessKey = this.configService.get<string>(
      'MINIO_ACCESS_KEY',
      'admin',
    );
    const secretKey = this.configService.get<string>(
      'MINIO_SECRET_KEY',
      'StrongPassword123',
    );
    const useSSL = this.configService.get<boolean>('MINIO_USE_SSL', false);

    // Log the config to verify it's being read correctly
    console.log(
      'MinIO Config:',
      JSON.stringify({ endPoint, port, accessKey, secretKey, useSSL }),
    );

    this.minioClient = new Minio.Client({
      endPoint,
      port,
      accessKey,
      secretKey,
      useSSL,
    });

    this.buckets = {
      avatars: this.configService.get<string>(
        'MINIO_BUCKET_AVATARS',
        'avatars',
      ),
      documents: this.configService.get<string>(
        'MINIO_BUCKET_DOCUMENTS',
        'documents',
      ),
      images: this.configService.get<string>('MINIO_BUCKET_IMAGES', 'images'),
      videos: this.configService.get<string>('MINIO_BUCKET_VIDEOS', 'videos'),
      audio: this.configService.get<string>('MINIO_BUCKET_AUDIO', 'audio'),
      models: this.configService.get<string>('MINIO_BUCKET_MODELS', 'models'),
      datasets: this.configService.get<string>(
        'MINIO_BUCKET_DATASETS',
        'datasets',
      ),
      backups: this.configService.get<string>(
        'MINIO_BUCKET_BACKUPS',
        'backups',
      ),
      logs: this.configService.get<string>('MINIO_BUCKET_LOGS', 'logs'),
      temp: this.configService.get<string>('MINIO_BUCKET_TEMP', 'temp'),
    };

    this.logger.log('StorageService initialized with MinIO');
  }

  async uploadFile(options: UploadFileOptions): Promise<FileInfo> {
    const { bucket, fileName, file, metadata = {} } = options;

    if (!this.buckets[bucket]) {
      throw new BadRequestException('Invalid bucket: ' + bucket);
    }

    const bucketName = this.buckets[bucket];
    const metaData = {
      ...metadata,
      'Content-Type': file.mimetype,
      'Content-Length': file.size.toString(),
    };

    try {
      await this.ensureBucketExists(bucketName);

      await this.minioClient.putObject(
        bucketName,
        fileName,
        file.buffer,
        file.size,
        metaData,
      );

      const url = await this.getFileUrl(bucketName, fileName);

      this.logger.log(
        'File uploaded successfully: ' + bucketName + '/' + fileName,
      );

      return {
        name: fileName,
        size: file.size,
        etag: '',
        lastModified: new Date(),
        metadata: metaData,
        url,
      };
    } catch (error) {
      this.logger.error('Failed to upload file: ' + error.message);
      throw new BadRequestException('Upload failed: ' + error.message);
    }
  }

  async uploadBuffer(options: UploadBufferOptions): Promise<FileInfo> {
    const { bucket, fileName, buffer, mimeType, metadata = {} } = options;

    if (!this.buckets[bucket]) {
      throw new BadRequestException('Invalid bucket: ' + bucket);
    }

    const bucketName = this.buckets[bucket];
    const size = buffer.length;
    const metaData = {
      ...metadata,
      'Content-Type': mimeType,
      'Content-Length': size.toString(),
    };

    try {
      await this.ensureBucketExists(bucketName);

      await this.minioClient.putObject(
        bucketName,
        fileName,
        buffer,
        size,
        metaData,
      );

      const url = await this.getFileUrl(bucketName, fileName);

      this.logger.log(
        'Buffer uploaded successfully: ' + bucketName + '/' + fileName,
      );

      return {
        name: fileName,
        size,
        etag: '',
        lastModified: new Date(),
        metadata: metaData,
        url,
      };
    } catch (error) {
      this.logger.error('Failed to upload buffer: ' + error.message);
      throw new BadRequestException('Upload failed: ' + error.message);
    }
  }

  async downloadFile(bucket: string, fileName: string): Promise<Readable> {
    const bucketName = this.getBucketName(bucket);

    try {
      const stream = await this.minioClient.getObject(bucketName, fileName);
      return stream;
    } catch (error) {
      this.logger.error('Failed to download file: ' + error.message);
      throw new NotFoundException('File not found: ' + bucket + '/' + fileName);
    }
  }

  async deleteFile(bucket: string, fileName: string): Promise<void> {
    const bucketName = this.getBucketName(bucket);

    try {
      await this.minioClient.removeObject(bucketName, fileName);
      this.logger.log('File deleted: ' + bucketName + '/' + fileName);
    } catch (error) {
      this.logger.error('Failed to delete file: ' + error.message);
      throw new NotFoundException('File not found: ' + bucket + '/' + fileName);
    }
  }

  async getFileUrl(
    bucket: string,
    fileName: string,
    expirySeconds?: number,
  ): Promise<string> {
    const bucketName = this.getBucketName(bucket);
    const expiry =
      expirySeconds || this.configService.get<number>('MINIO_URL_EXPIRY', 3600);

    try {
      const url = await this.minioClient.presignedGetObject(
        bucketName,
        fileName,
        expiry,
      );
      return url;
    } catch (error) {
      this.logger.error('Failed to get file URL: ' + error.message);
      throw new NotFoundException('File not found: ' + bucket + '/' + fileName);
    }
  }

  async listFiles(bucket: string, prefix?: string): Promise<FileInfo[]> {
    const bucketName = this.getBucketName(bucket);
    const files: FileInfo[] = [];

    try {
      const stream = this.minioClient.listObjects(bucketName, prefix, true);

      for await (const obj of stream) {
        if (obj.name) {
          const url = await this.getFileUrl(bucketName, obj.name);
          files.push({
            name: obj.name,
            size: obj.size || 0,
            etag: obj.etag || '',
            lastModified: obj.lastModified || new Date(),
            metadata: obj.metadata || {},
            url,
          });
        }
      }

      return files;
    } catch (error) {
      this.logger.error('Failed to list files: ' + error.message);
      throw new BadRequestException('List failed: ' + error.message);
    }
  }

  async fileExists(bucket: string, fileName: string): Promise<boolean> {
    const bucketName = this.getBucketName(bucket);

    try {
      await this.minioClient.statObject(bucketName, fileName);
      return true;
    } catch (error) {
      return false;
    }
  }

  async getFileMetadata(
    bucket: string,
    fileName: string,
  ): Promise<Record<string, any>> {
    const bucketName = this.getBucketName(bucket);

    try {
      const stat = await this.minioClient.statObject(bucketName, fileName);
      return {
        size: stat.size,
        etag: stat.etag,
        lastModified: stat.lastModified,
        metadata: stat.metaData,
      };
    } catch (error) {
      this.logger.error('Failed to get file metadata: ' + error.message);
      throw new NotFoundException('File not found: ' + bucket + '/' + fileName);
    }
  }

  private getBucketName(key: string): string {
    if (!this.buckets[key]) {
      throw new BadRequestException('Invalid bucket: ' + key);
    }
    return this.buckets[key];
  }

  private async ensureBucketExists(bucketName: string): Promise<void> {
    try {
      const exists = await this.minioClient.bucketExists(bucketName);
      if (!exists) {
        await this.minioClient.makeBucket(bucketName);
        this.logger.log('Bucket created: ' + bucketName);
      }
    } catch (error) {
      this.logger.error('Failed to ensure bucket exists: ' + error.message);
      throw error;
    }
  }
}
