source /usr/share/cachyos-fish-config/cachyos-config.fish

# overwrite greeting
# potentially disabling fastfetch
#function fish_greeting
#    # smth smth
#end
# Вимикаємо стандартний запуск fastfetch від CachyOS
function fish_greeting
    # Тут тепер пусто, тому привітання вимикається повністю
end

# Зміна кольорів синтаксису Fish під наш стиль
set -g fish_color_command a63a50
set -g fish_color_param e0e0e0
set -g fish_color_keyword 540d1a
set -g fish_color_quote a88b32
set -g fish_color_redirection e0e0e0
set -g fish_color_end e0e0e0
set -g fish_color_error ff5555

# Перефарбовуємо prompt (якщо CachyOS використовує стандартні змінні)
set -g fish_color_cwd 540d1a
set -g fish_color_user a63a50
set -g fish_color_host 540d1a

fish_add_path /home/placek/.spicetify
