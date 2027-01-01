<img width="1920" height="1080" alt="image" src="https://github.com/user-attachments/assets/84f45c84-2418-46d7-821a-5175ca0177c4" />

## Структура конфигурации

- `hosts/<имя>/configuration.nix` подключает оборудование хоста, профили и отдельные модули.
- `profiles/common.nix` объединяет оболочку, CLI, приложения и оформление. Оба хоста также используют `laptop` и `office`. Только `nomad` подключает `dev` с инструментами разработки, Docker и libvirt.
- `modules/core/home-manager.nix` подключает Home Manager и задаёт общие параметры пользователя.
- В `modules/` каждый компонент может задавать параметры NixOS и `home-manager.users.${primaryUser}` в одном файле. Пример — `modules/shell/zsh.nix`. Новые модули подключаются явно через `imports`.

## Проверка без активации

```sh
nix eval --no-write-lock-file .#nixosConfigurations.nomad.config.system.build.toplevel.drvPath
nix eval --no-write-lock-file .#nixosConfigurations.lab-rat.config.system.build.toplevel.drvPath
```
