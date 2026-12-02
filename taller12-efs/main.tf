#Configuracion del proveedor
provider "aws" {
  region = var.region
}

#Creamos el security group
resource "aws_security_group" "mi-sg-efs-instancias-taller14" {
  name        = "mi-security-group-terraform-efs-instancias"
  description = "Security group para instancia EC2 con EFS"
  vpc_id      = "vpc-09b14f4b1df091d8b"

}

#Creamos el security group
resource "aws_security_group" "mi-sg-efs-taller14" {
  name = "mi-security-group-terraform-efs"
  description = "security group para instancia de terraform"
  vpc_id = "vpc-09b14f4b1df091d8b"
  #reglas de entrada SSH

}

#Reglas Entrada SG Instancias
resource "aws_vpc_security_group_ingress_rule" "entrada_ssh_instancias" {
  security_group_id=aws_security_group.mi-sg-efs-instancias-taller14.id
  ip_protocol="tcp"
  from_port=22
  to_port=22
  cidr_ipv4="0.0.0.0/0"
}

#Salida
#Reglas SG EFS

resource "aws_vpc_security_group_egress_rule" "salida_efs" {
  security_group_id = aws_security_group.mi-sg-efs-instancias-taller14.id
  ip_protocol = "tcp"
  from_port = 2049
  to_port = 2049
  #Defino el destino
  referenced_security_group_id = aws_security_group.mi-sg-efs-taller14.id
}

#Salida de Internet all traficc
 resource "aws_vpc_security_group_ingress_rule" "salida_internet" {
   security_group_id = aws_security_group.mi-sg-efs-instancias-taller14.id
   ip_protocol="-1"
   #Destino
   cidr_ipv4="0.0.0.0/0"
}

#Reglas Sg EFS
#Entrada
#Regla entrada para el puerto 2049 
resource "aws_vpc_security_group_ingress_rule" "entrada_efs" {
  security_group_id = aws_security_group.mi-sg-efs-taller14.id
  ip_protocol = "tcp"
  from_port = 2049
  to_port = 2049
  #Origen
  referenced_security_group_id = aws_security_group.mi-sg-efs-instancias-taller14.id
}

#no se requiere reglas de salida


