#Configuracion del proveedor
provider "aws" {
  region = var.region
}

#Creamos el security group
resource "aws_security_group" "mi-sg-efs-instancias" {
  name        = "mi-security-group-terraform-efs-instancias"
  description = "Security group para instancia EC2 con EFS"
  vpc_id      = "vpc-09b14f4b1df091d8b"

}

#Creamos el security group
resource "aws_security_group" "mi-sg-efs" {
  name = "mi-security-group-terraform-efs"
  description = "security group para instancia de terraform"
  vpc_id = "vpc-09b14f4b1df091d8b"
  #reglas de entrada SSH
 
}

#Reglas Entrada SG Instancias
resource "aws-vpc_security_group_ingress_rule" "ingress_ssh_instancias" {
  security_group_id=aws_security_group.mi-sg-efs-instancias.id
  ip_protocol="tcp"
  from_port=22
  to_port=22
  cidr_ipv4="0.0.0.0/0"
}

#Salida
#Reglas SG EFS

resource "aws_vpc_security_group_egress_rule" "egress_nfs_efs" {
  security_group_id = aws_security_group.mi-sg-efs.id
  ip_protocol = "tcp"
  from_port = 2049
  to_port = 2049
  cidr_ipv4 = "0.0.0.0/0"
}

#Declaracion de los recursos a aprovisionar AWS
resource "aws_instance" "mi_instancia_efs" {
  ami=var.ami_id
  instance_type = var.tipo_instancia
  key_name= var.nombre_llave
  security_groups = [ aws_security_group.mi-sg-efs.name ]
    count = var.cantidad_instancias
  tags={
    Name = "Mi instancia EFS -${count.index+1}"
  }
  vpc_security_group_ids =[aws_security_group.mi-sg-efs-instancias.id]
}

