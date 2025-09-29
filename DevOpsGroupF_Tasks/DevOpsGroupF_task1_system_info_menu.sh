#!/bin/bash
# ==========================================
# Task 1: System Info Menu
 
# Authors: DevOps Group F
# Shahd Abd-Ellatif
# Prudence Anumudu
# Juliet Nwaeze
# Sarah Okoli
# Tupochele Chatuwa
# Tabitha Ndungu

 
# Date:   September 28, 2025
# File:   system_info.sh
# Description:
#   A menu-driven shell script that lets a user:
#     1. View disk usage
#     2. Check memory stats
#     3. See running processes
#     4. Exit the program
# ==========================================
 
# Function to view disk usage
 
disk_usage() {
  echo "Display disk usage"
  df -h
  echo "================"
}
 
# Function to show memory  statistics
 
memory_stats() {
  echo "Memory stats"
  free -h
  echo "==============="
 
}
 
# Function to see running processes
 
running_process() {
  echo "Running Processes"
  ps aux
  echo "================="
}
 
# Function to display menu
 
display_menu() {
 
clear
   echo "==============================="
   echo "           SYSTEM INFO          "
   echo "==============================="
   echo "1) View disk usage"
   echo "2) Check memory stats"
   echo "3) See running processes"
   echo "4) Exit"
   echo "==============================="
   echo -n "Enter your choice [1-4]: "
}
 
while true
do
display_menu
read -r choice
case $choice in
1) 
   disk_usage
   ;;
2)
   memory_stats
   ;;
3)
   running_process
   ;;
4)
  break
  ;;
*)
  echo "invalid choice $choice"
  ;;
esac
 
echo -n "press enter to return to the menu"
read -r
done
