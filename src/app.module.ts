import { Module } from '@nestjs/common';
import { McpModule, McpTransportType } from '@rekog/mcp-nest';
import { HackerNewsService } from './hacker-news/hacker-news.service';

@Module({
  imports: [
    McpModule.forRoot({
      name: 'hacker-news-mcp',
      version: '1.0.0',
      instructions: 'This MCP server provides access to Hacker News data.',
      transport: [McpTransportType.SSE, McpTransportType.STREAMABLE_HTTP],
      sseEndpoint: 'sse',
    }),
  ],
  controllers: [],
  providers: [HackerNewsService],
})
export class AppModule {}
