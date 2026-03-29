import { Injectable } from '@nestjs/common';
import * as os from 'os';
import { v4 as uuidv4 } from 'uuid';

@Injectable()
export class AppService {
  getMemoryUsage() {
    const memoryUsage = process.memoryUsage();
    return {
      uid: uuidv4(),
      processId: process.pid,
      hostname: os.hostname(),
      memoryUsage: `${memoryUsage.heapUsed / 1024 / 1024} MB`,
      memoryTotal: `${memoryUsage.heapTotal / 1024 / 1024} MB`,
      memoryFree: `${memoryUsage.external / 1024 / 1024} MB`,
      rss: `${memoryUsage.rss / 1024 / 1024} MB`,
    };
  }
}
