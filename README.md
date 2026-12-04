# Infraestrutura como Código: Provisionamento de um Servidor Web (Apache)

Projeto da **Formação Linux Fundamentals** da [DIO](https://www.dio.me/).

O script `iac2.sh` transforma uma máquina Linux recém-criada (Ubuntu/Debian) em um **servidor web pronto para uso**, sem nenhum passo manual. Basta rodar o script em cada nova máquina virtual.

## O que o script faz

1. Confere se está rodando como **root**.
2. Atualiza o sistema (`apt-get update` e `apt-get upgrade`).
3. Instala o **Apache2**, o **unzip** e o **wget**.
4. Baixa a aplicação web de exemplo ([linux-site-dio](https://github.com/denilsonbonatti/linux-site-dio)) em `/tmp`, descompacta e copia os arquivos para `/var/www/html`.
   - Se o download falhar, publica uma página HTML padrão, para o servidor nunca ficar sem conteúdo.
5. Ajusta o dono dos arquivos para o usuário do Apache (`www-data`).
6. Habilita e reinicia o serviço do Apache.
7. Remove os arquivos temporários e mostra o endereço IP para acessar o site.

## Como executar

```bash
git clone https://github.com/Trotte3/linux-projeto2-iac.git
cd linux-projeto2-iac
chmod +x iac2.sh
sudo ./iac2.sh
```

Depois, abra `http://IP-DO-SERVIDOR` no navegador.

## Como conferir

```bash
systemctl status apache2     # serviço ativo
ls /var/www/html             # arquivos do site publicados
curl -I http://localhost     # deve responder HTTP/1.1 200 OK
```

## Tecnologias

- Linux (Ubuntu Server)
- Shell Script (Bash)
- Apache HTTP Server
- Git e GitHub
