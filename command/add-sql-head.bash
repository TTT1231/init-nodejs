#!/bin/bash

# 严格符合以下格式：
# -- -----------sh 脚本生成----------------
# -- 迁移ID: [migration文件夹名称]
# -- 创建日期:[sh脚本创建日期]
# -- 变更摘要: [变更摘要]
# -- 回滚方案: [回滚方案]

MIGRATIONS_DIR="../prisma/migrations"

find "$MIGRATIONS_DIR" -name "migration.sql" | while read -r file; do
  # 检查是否存在标准头信息
  if ! grep -q '^-- -----------sh 脚本生成----------------' "$file"; then
    migration_id=$(basename "$(dirname "$file")")
    header="-- -----------sh 脚本生成----------------
-- 迁移ID: $migration_id
-- 创建日期: $(date +'%Y-%m-%d %H:%M:%S')
-- 变更摘要:
-- 回滚方案:

"
    # 插入头信息到文件开头
    echo "$header" > temp_file
    cat "$file" >> temp_file
    mv temp_file "$file"

    echo "✅ 已为 $file 添加标准注释头"
  fi
done
