#!/bin/bash

# Total memory size
TOTAL_MEMORY=100

# Arrays to store memory blocks
declare -a block_size
declare -a block_status   # 0 = free, 1 = allocated

# Initialize memory (10 blocks)
init_memory() {
    for i in {0..9}
    do
        block_size[$i]=10
        block_status[$i]=0
    done
}

# Display memory
display_memory() {
    echo "-----------------------------"
    echo "Block | Size | Status"
    echo "-----------------------------"
    for i in ${!block_size[@]}
    do
        status="Free"
        if [ ${block_status[$i]} -eq 1 ]; then
            status="Allocated"
        fi
        echo "$i     | ${block_size[$i]}   | $status"
    done
    echo "-----------------------------"
}

# First Fit Allocation
first_fit() {
    read -p "Enter memory size to allocate: " size
    for i in ${!block_size[@]}
    do
        if [ ${block_status[$i]} -eq 0 ] && [ ${block_size[$i]} -ge $size ]; then
            block_status[$i]=1
            echo "Allocated in block $i"
            return
        fi
    done
    echo "Allocation failed!"
}

# Best Fit Allocation
best_fit() {
    read -p "Enter memory size to allocate: " size
    best_index=-1
    best_size=9999

    for i in ${!block_size[@]}
    do
        if [ ${block_status[$i]} -eq 0 ] && [ ${block_size[$i]} -ge $size ]; then
            if [ ${block_size[$i]} -lt $best_size ]; then
                best_size=${block_size[$i]}
                best_index=$i
            fi
        fi
    done

    if [ $best_index -ne -1 ]; then
        block_status[$best_index]=1
        echo "Allocated in block $best_index"
    else
        echo "Allocation failed!"
    fi
}

# Worst Fit Allocation
worst_fit() {
    read -p "Enter memory size to allocate: " size
    worst_index=-1
    worst_size=-1

    for i in ${!block_size[@]}
    do
        if [ ${block_status[$i]} -eq 0 ] && [ ${block_size[$i]} -ge $size ]; then
            if [ ${block_size[$i]} -gt $worst_size ]; then
                worst_size=${block_size[$i]}
                worst_index=$i
            fi
        fi
    done

    if [ $worst_index -ne -1 ]; then
        block_status[$worst_index]=1
        echo "Allocated in block $worst_index"
    else
        echo "Allocation failed!"
    fi
}

# Free memory
free_memory() {
    read -p "Enter block number to free: " index
    if [ ${block_status[$index]} -eq 1 ]; then
        block_status[$index]=0
        echo "Block $index freed"
    else
        echo "Block already free!"
    fi
}

# Main menu
main_menu() {
    while true
    do
        echo ""
        echo "====== Dynamic Memory Tool ======"
        echo "1. Display Memory"
        echo "2. Allocate (First Fit)"
        echo "3. Allocate (Best Fit)"
        echo "4. Allocate (Worst Fit)"
        echo "5. Free Memory"
        echo "6. Exit"
        read -p "Enter choice: " choice

        case $choice in
            1) display_memory ;;
            2) first_fit ;;
            3) best_fit ;;
            4) worst_fit ;;
            5) free_memory ;;
            6) exit 0 ;;
            *) echo "Invalid choice!" ;;
        esac
    done
}

# Run program
init_memory
main_menu
