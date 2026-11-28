#!/bin/bash

# Este script crea enlaces simbólicos para directorios y archivos de configuración
# que están en el repositorio de dotfiles.

# ----------------------------------------------------
# 1. Definición de Variables y Directorios
# ----------------------------------------------------

# Directorio de donde se ejecuta el script (debe ser el directorio de dotfiles)
DOTFILES_DIR=$(pwd)
# Directorio de destino para las configuraciones XDG
CONFIG_DIR="$HOME/.config"
# Directorio de destino para los archivos directos en ~
HOME_DIR="$HOME"

# Lista de directorios de configuración a enlazar dentro de ~/.config
CONFIG_DIRS=(
    "aerospace"
    "doom"
    "firefox"
    "kitty"
    "nvim"
    "starship"
		"tmux"
)

# Lista de archivos de configuración a enlazar directamente dentro de ~
HOME_FILES=(
    ".zshrc"
		".gitignore"
		".gitconfig"
)

# ----------------------------------------------------
# 2. Funciones
# ----------------------------------------------------

# Función para crear el enlace simbólico
create_symlink() {
    local source_path="$1"
    local target_path="$2"
    local type="$3" # 'DIR' o 'FILE'

    # Verificar si el enlace ya existe y es correcto
    if [ -L "$target_path" ]; then
        echo "Enlace simbólico existente: $target_path"
    # Verificar si ya existe algo en el destino (no es un enlace)
    elif [ "$type" == "DIR" ] && [ -d "$target_path" ]; then
        echo "Advertencia: El directorio $target_path ya existe. Se recomienda moverlo antes de crear el enlace."
    elif [ "$type" == "FILE" ] && [ -f "$target_path" ]; then
        echo "Advertencia: El archivo $target_path ya existe. Se recomienda moverlo/renombrarlo antes de crear el enlace."
    else
        # Crear el enlace simbólico (ln -s) y forzar la sobreescritura si es necesario (f)
        ln -sf "$source_path" "$target_path"
        echo "Creado enlace simbólico ($type): $target_path -> $source_path"
    fi
}

# ----------------------------------------------------
# 3. Ejecución Principal
# ----------------------------------------------------

echo "Iniciando la instalación de Dotfiles..."

# --- a) Enlazar directorios en ~/.config ---
mkdir -p "$CONFIG_DIR"
echo "--- Enlazando directorios en $CONFIG_DIR ---"

for dir_name in "${CONFIG_DIRS[@]}"; do
    SOURCE="$DOTFILES_DIR/$dir_name"
    TARGET="$CONFIG_DIR/$dir_name"
    
    if [ -d "$SOURCE" ]; then
        create_symlink "$SOURCE" "$TARGET" "DIR"
    else
        echo "Error: Directorio fuente no encontrado: $SOURCE"
    fi
done

# --- b) Enlazar archivos directos en ~ ---
echo "--- Enlazando archivos directos en $HOME_DIR ---"

for file_name in "${HOME_FILES[@]}"; do
    SOURCE="$DOTFILES_DIR/$file_name"
    TARGET="$HOME_DIR/$file_name"
    
    if [ -f "$SOURCE" ]; then
        create_symlink "$SOURCE" "$TARGET" "FILE"
    else
        echo "Error: Archivo fuente no encontrado: $SOURCE"
    fi
done

# --- c) Enlazar archivos independientes ---
# Lazygit (macOS: ~/Library/Application Support/lazygit, Linux: ~/.config/lazygit)
LAZYGIT_DIR="$(lazygit --print-config-dir 2>/dev/null || echo "$HOME/Library/Application Support/lazygit")"
create_symlink "$DOTFILES_DIR/lazygit/config.yml" "$LAZYGIT_DIR/config.yml" "FILE"

echo "---"
echo "Instalación completada. Reinicia tu shell o ejecuta 'source ~/.zshrc' para aplicar los cambios."
