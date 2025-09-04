#!/bin/bash

exibir_menu() {
	dialog --clear --backtitle "Explorador"\
	--title "Explorador" \
	--menu "Escolha uma opção" 15 50 10\
	1 "Criar arquivo"\
	2 "Exibir conteúdo" \
	3 "Exibir arquivos" \
	4 "Exibir serviços" \
	5 "Exibir configuração de rede"\
	6 "Configurar endereço IP"\
	7 "Habilitar Firewall" \
	8 "Verificar espaço em disco" \
	9 "Exibir estatísticas de interface de rede" \
	10 "Monitorar uso de CPU" \
    	11 "Monitorar uso de memória" \
    	12 "Monitorar uso de disco" \
	13 "Sair" \
	2>temp
}

criar_arq() {
	dialog --inputbox "Entre com o nome do arquivo:" 10 50 2>temp
	filename=$(<temp)
	touch "$filename"
	dialog --msgbox "Arquivo '$filename' criado!" 10 50
}

exibir_cont() {
	dialog --inputbox "Entre com o nome do arquivo para exibição:" 10 50 2>temp
	filename=$(<temp)
	content=$(cat "$filename")
	dialog --title "Conteúdo do arquivo $filename" --msgbox "$content" 20 50 
}

exibir_arquivos() {
	files=$(ls -l)
	dialog --title "Lista de Arquivos e Diretórios" --msgbox "$files" 20 50
}

exibir_processos() {
	ps aux > temp
	dialog --textbox temp 20 80
}

exibir_config() {
	config=$(ifconfig)
	dialog --title "Configuração de Rede" --msgbox "$config" 20 50
}

configura_ip() {
	dialog --inputbox "Entre com o nome da interface de rede:" 10 50 2>temp
	interface=$(<temp)
	dialog --inputbox "Entre com o endereço de IP:" 10 50 2>temp
	ip_address=$(<temp)
	ifconfig "$interface" "$ip_address"
	dialog --msgbox "Endereço IP configurado com sucesso para '$interface'." 10 50
}

hab_firewall() {
	systemctl start firewalld
	dialog --msgbox "Firewall iniciado com sucesso." 10 50
}

espaco_disco() {
	df -h > temp
	dialog --textbox temp 20 50
}

# Função para exibir estatísticas de interface de rede
show_network_interface_stats() {
    netstat -i > interface_stats.txt
    dialog --title "Estatísticas de Interface de Rede" --textbox interface_stats.txt 20 50
    rm interface_stats.txt
}

# Função para monitorar uso de CPU
monitor_cpu() {
    top -n 1 | grep "Cpu(s)" > temp
    cpu_usage=$(awk '{print $2+$4+$6}' temp)
    dialog --msgbox "Uso atual de CPU: $cpu_usage%" 10 50
}

# Função para monitorar uso de memória
monitor_memory() {
    free -m > temp
    total_memory=$(awk 'NR==2{print $2}' temp)
    used_memory=$(awk 'NR==2{print $3}' temp)
    dialog --msgbox "Uso atual de memória: $used_memory MB de $total_memory MB" 10 50
}

# Função para monitorar uso de disco
monitor_disk() {
    df -h > temp
    dialog --textbox temp 20 50
}

while true; do
	exibir_menu
	option=$(<temp)
	case $option in
		1) criar_arq ;;
		2) exibir_cont ;;
		3) exibir_arquivos ;;
		4) exibir_processos ;;
		5) exibir_config ;;
		6) configura_ip ;;
		7) hab_firewall ;; 
		8) espaco_disco ;;
		9) show_network_interface_stats ;;
		10) monitor_cpu ;;
        	11) monitor_memory ;;
        	12) monitor_disk ;;
		13) break ;;
	esac
done

rm temp
