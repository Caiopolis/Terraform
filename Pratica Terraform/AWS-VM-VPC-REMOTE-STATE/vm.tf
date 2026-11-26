// Documentação Chave Conexão: https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/key_pair
//Documentação importando arquivos: https://developer.hashicorp.com/terraform/language/functions/file
// Documentação Instancia Aws: https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/instance#argument-reference

resource "aws_key_pair" "deployer" {
  key_name   = "aws-key"
  public_key = file("./aws.pub")
}

resource "aws_instance" "vm" {
  ami                         = "ami-0c30b7300f5fb34cd"
  instance_type               = "t2.micro"
  key_name                    = aws_key_pair.deployer.key_name
  subnet_id                   = data.terraform_remote_state.vpc.outputs.subnet_id
  vpc_security_group_ids      = [data.terraform_remote_state.vpc.outputs.security_id]
  associate_public_ip_address = true

  tags = {
    Name = "vm-terraform"
  }
}