import { 
    Entity, 
    Column, 
    PrimaryGeneratedColumn, 
    CreateDateColumn, 
    UpdateDateColumn,
    ManyToOne,
    JoinColumn
} from 'typeorm';
import { User } from '../../users/entities/user.entity';

@Entity('ai_models')
export class AIModel {
    @PrimaryGeneratedColumn('uuid')
    id: string;

    @Column()
    name: string;

    @Column()
    version: string;

    @Column({ nullable: true })
    description: string;

    @Column()
    type: string;

    @Column({ nullable: true })
    framework: string;

    @Column({ name: 'model_path', nullable: true })
    modelPath: string;

    @Column({ type: 'jsonb', nullable: true })
    config: any;

    @Column({ default: 'inactive' })
    status: string;

    @Column({ type: 'float', nullable: true })
    accuracy: number;

    @Column({ name: 'size_bytes', nullable: true })
    sizeBytes: number;

    @Column({ name: 'created_by', nullable: true })
    createdBy: string;

    @ManyToOne(() => User)
    @JoinColumn({ name: 'created_by' })
    creator: User;

    @CreateDateColumn({ name: 'created_at' })
    createdAt: Date;

    @UpdateDateColumn({ name: 'updated_at' })
    updatedAt: Date;
}
