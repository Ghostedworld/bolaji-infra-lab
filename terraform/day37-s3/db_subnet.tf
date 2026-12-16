#resource "aws_subnet" "public2" {
  #vpc_id = aws_vpc.main.id
  #cidr_block = "10.0.2.0/24"
  #availability_zone = "us-east-1b"
  #map_public_ip_on_launch = true

  #tags ={
    ##Name = "public_subnet_2"
  ##}
##}

##resource "aws_db_subnet_group" "default" {
  #name = "main-db-subnet-group"
  #subnet_ids = [aws_subnet.public.id, aws_subnet.public2.id]
  
  #tags = {
    #Name = "DB subnet group"
  #}
#}

#resource "aws_security_group" "rds_sg" {
  #name = "rds-postgres-sg"
  #description = "Allow PostgreSQL inbound traffic"
  #vpc_id = aws_vpc.main.id

  #ingress {
    #from_port = 5432
    #to_port = 5432
    #protocol = "tcp"
    #security_groups = [aws_security_group.web_sg.id]
  #}

  #tags = {
    #Name = "rds-postgres-sg"
  #}
#}

#resource "aws_db_instance" "default" {
  #identifier = "web-app-db"
  #engine = "postgres"
  #instance_class = "db.t3.micro"
  #allocated_storage = 20
  #storage_type = "gp3"
  #storage_encrypted = true

  #db_name = "appdb"
  #username = "dbadmin"
  #manage_master_user_password = true
  
  #db_subnet_group_name = aws_db_subnet_group.default.name
  #vpc_security_group_ids = [aws_security_group.rds_sg.id]
  #publicly_accessible = false

  #backup_retention_period = 0
  #skip_final_snapshot = true
#}
