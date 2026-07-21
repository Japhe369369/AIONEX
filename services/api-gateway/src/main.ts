import { NestFactory } from '@nestjs/core';
import { AppModule } from './app.module';

async function bootstrap() {
  const app = await NestFactory.create(AppModule);
  await app.listen(3000);
  console.log('=========================================');
  console.log('   AIONEX API Gateway');
  console.log('=========================================');
  console.log('   Server:  http://localhost:3000');
  console.log('   API:     http://localhost:3000/api/v1');
  console.log('   Health:  http://localhost:3000/api/v1/health');
  console.log('=========================================');
}
bootstrap();
