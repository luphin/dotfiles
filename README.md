#### Clonar repo

`git clone <URL_DE_TU_REPOSITORIO> ~/dotfiles`

#### install.sh

```bash 
chmod +x install.sh

./install.sh
```


#### Firefox

Buscar `about:profile` y encontrar la ruta, luego crear el archivo `chrome`.  
Luego `ln -s ~dotfiles/firefox/userChrome.css [ruta-completa/chrome/]`
