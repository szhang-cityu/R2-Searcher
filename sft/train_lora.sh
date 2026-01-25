#!/bin/bash
#SBATCH --job-name=sft            # 作业名称-请修改为自己任务名字 
#SBATCH --cpus-per-task=4             # 每个任务使用的CPU核心数
#SBATCH --output=/home/szhang844/autorefine/AutoRefine/sft/sft_log.txt        # 标准输出文件名 (%j 表示作业ID)-请修改为自己路径
#SBATCH --error=/home/szhang844/autorefine/AutoRefine/sft/sft_error.txt 
#SBATCH --mem=200G                      # 申请100GB内存
#SBATCH --time=12:00:00               # 运行时间限制，格式为hh:mm:ss

CUDA_VISIBLE_DEVICES="1,2,3" python train_lora_adv.py