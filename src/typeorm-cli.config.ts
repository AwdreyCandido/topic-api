import { DataSource } from 'typeorm';

const AppDataSource = new DataSource({
  type: 'mysql',
  host: 'localhost',
  port: 3306,
  username: 'root',
  password: 'your_password',
  database: 'topic_app',
  synchronize: false,
  entities: [],
  migrations: ['src/migrations/*.js'],
});

export default AppDataSource;
