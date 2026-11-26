output "vm_ip" {
  description = "Chave para SSH"
  value       = aws_instance.vm.public_ip
}