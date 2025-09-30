#!/bin/bash

# Este script crea enlaces simbólicos para los directorios de configuración
# que están en el repositorio de dotfiles.

# ----------------------------------------------------
# 1. Definición de Variables y Directorios
# ----------------------------------------------------

# Directorio de donde se ejecuta el script (debe ser el directorio de dotfiles)
DOTFILES_DIR=$(pwd)
# Directorio de destino para la mayoría de las configuraciones (XDG Base Directory)
CONFIG_DIR="$HOME/.config"

# Lista de directorios de configuración a enlazar dentro de ~/.config
# (Estos nombres deben coincidir con las carpetas en el repositorio)
CONFIG_DIRS=(
    "aerospace"
    "doom"
    "kitty"
    "nvim"
    "starship"
)

# ----------------------------------------------------
# 2. Funciones
# ----------------------------------------------------

# Función para crear el enlace simbólico
create_symlink() {
    local source_path="$1"
    local target_path="$2"

    # Verificar si el enlace ya existe y si es correcto
    if [ -L "$target_path" ]; then
        echo "Enlace simbólico existente: $target_path"
    # Verificar si ya existe algo en el destino (no es un enlace)
    elif [ -d "$target_path" ]; then
        echo "Advertencia: El directorio $target_path ya existe. Se recomienda moverlo antes de crear el enlace."
    else
        # Crear el enlace simbólico (ln -s) y forzar la sobreescritura si es necesario (f)
        ln -sf "$source_path" "$target_path"
        echo "Creado enlace simbólico: $target_path -> $source_path"
    fi
}

# ----------------------------------------------------
# 3. Ejecución Principal
# ----------------------------------------------------

echo "Iniciando la instalación de Dotfiles..."

# Asegurarse de que el directorio ~/.config exista
mkdir -p "$CONFIG_DIR"
echo "Directorio base de configuración: $CONFIG_DIR"
echo "---"

# Iterar sobre los directorios de configuración
for dir_name in "${CONFIG_DIRS[@]}"; do
    SOURCE="$DOTFILES_DIR/$dir_name"
    TARGET="$CONFIG_DIR/$dir_name"
    
    # Asegurarse de que la fuente exista
    if [ -d "$SOURCE" ]; then
        create_symlink "$SOURCE" "$TARGET"
    else
        echo "Error: Directorio fuente no encontrado: $SOURCE"
    fi
done

echo "---"
echo "Instalación completada. Reinicia tu shell para aplicar los cambios."
