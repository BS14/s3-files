# S3 Mount Point

resource "aws_s3files_mount_target" "this" {
  for_each        = { for idx, subnet in aws_subnet.private : idx => subnet.id }
  file_system_id  = aws_s3files_file_system.this.id
  subnet_id       = each.value
  security_groups = [aws_security_group.s3_files_sg.id]
}
