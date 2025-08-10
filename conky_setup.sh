#!/bin/bash

# This script will install Conky and its dependencies,
# create three configuration files, set up NAS share directories,
# and start the Conky instances.

echo "This script will:
- Install Conky.
- Install necessary dependencies.
- Create .conkyrc_left, .conkyrc_right, and .conkyrc_multimedia files.
- Create NAS share directories.
"
echo "This script requires sudo privileges."
echo ""

# --- Step 1: Install Conky and other dependencies ---
echo "Step 1: Installing Conky and dependencies..."
sudo apt-get update
sudo apt-get install conky-all curl iostat -y

# --- Step 2: Set up NAS share directories ---
echo "Step 2: Creating NAS share directories..."
mkdir -p /home/mikko/nas-share/muut
mkdir -p /home/mikko/nas-share/tv-sarjat
mkdir -p /home/mikko/nas-share/ghost
mkdir -p /home/mikko/nas-share/urheilu
mkdir -p /home/mikko/nas-share/animaatiot

# --- Step 3: Create the Conky configuration files ---
echo "Step 3: Creating Conky configuration files..."

# Conky configuration for the left side
cat > ~/.conkyrc_left << EOF
-- Conky settings for KDE Plasma on Wayland
conky.config = {
    -- Window and display
    own_window = true,
    own_window_type = 'normal',
    own_window_transparent = true,
    own_window_argb_visual = true,
    own_window_argb_value = 100,
    own_window_hints = 'undecorated,below,sticky,skip_taskbar,skip_pager',
    
    -- The key to fixing drawing issues
    double_buffer = true,
    
    -- Appearance
    alignment = 'top_left',
    background = false,
    border_width = 1,
    draw_borders = false,
    draw_graph_borders = true,
    draw_outline = false,
    draw_shades = false,
    gap_x = 10,
    gap_y = 10,
    minimum_width = 250,
    
    -- Text and data
    font = 'Sans:size=10',
    default_color = 'white',
    uppercase = false,
    use_spacer = 'none',
    use_xft = true,
    
    -- Refresh interval
    update_interval = 1.0,
    
    -- Other settings
    cpu_avg_samples = 2,
    net_avg_samples = 2,
    no_buffers = true,
}

-- The text block to be displayed
conky.text = [[
${font Sans-Bold:size=12}$nodename${font}
$hr
${color grey}Uptime:${color} $uptime
${color grey}Kernel:${color} $kernel
${color grey}CPU Overall:${color} ${cpu cpu0}% ${alignr}${cpubar cpu0 8,60}
${cpugraph cpu0 15,245 FFFFFF FFFFFF -l}

${color grey}Core 1:${color} ${cpu cpu1}% ${alignr}${cpubar cpu1 8,60}
${cpugraph cpu1 15,245 FFFFFF FFFFFF -l}

${color grey}Core 2:${color} ${cpu cpu2}% ${alignr}${cpubar cpu2 8,60}
${cpugraph cpu2 15,245 FFFFFF FFFFFF -l}

${color grey}Processes:${color} ${processes} ${alignr}Run:${color} ${running_processes}
${color grey}CPU Load:${color} ${loadavg}

${font Sans-Bold:size=12}NAS SHARES${font}
$hr
${color grey}Muut:${color} ${fs_used_perc /home/mikko/nas-share/muut}% ${alignr}${fs_bar 8,60 /home/mikko/nas-share/muut}
${color grey}TV Sarjat:${color} ${fs_used_perc /home/mikko/nas-share/tv-sarjat}% ${alignr}${fs_bar 8,60 /home/mikko/nas-share/tv-sarjat}
${color grey}Ghost:${color} ${fs_used_perc /home/mikko/nas-share/ghost}% ${alignr}${fs_bar 8,60 /home/mikko/nas-share/ghost}
${color grey}Urheilu:${color} ${fs_used_perc /home/mikko/nas-share/urheilu}% ${alignr}${fs_bar 8,60 /home/mikko/nas-share/urheilu}
${color grey}Animaatiot:${color} ${fs_used_perc /home/mikko/nas-share/animaatiot}% ${alignr}${fs_bar 8,60 /home/mikko/nas-share/animaatiot}

${font Sans-Bold:size=12}TOP 10 PROCESSES${font}
$hr
${color grey}Name${alignr}CPU%   MEM%
${color} ${top name 1} ${alignr}${top cpu 1}%   ${top mem 1}%
${color} ${top name 2} ${alignr}${top cpu 2}%   ${top mem 2}%
${color} ${top name 3} ${alignr}${top cpu 3}%   ${top mem 3}%
${color} ${top name 4} ${alignr}${top cpu 4}%   ${top mem 4}%
${color} ${top name 5} ${alignr}${top cpu 5}%   ${top mem 5}%
${color} ${top name 6} ${alignr}${top cpu 6}%   ${top mem 6}%
${color} ${top name 7} ${alignr}${top cpu 7}%   ${top mem 7}%
${color} ${top name 8} ${alignr}${top cpu 8}%   ${top mem 8}%
${color} ${top name 9} ${alignr}${top cpu 9}%   ${top mem 9}%
${color} ${top name 10} ${alignr}${top cpu 10}%   ${top mem 10}%
]]
EOF

# Conky configuration for the right side
cat > ~/.conkyrc_right << EOF
-- Conky settings for KDE Plasma on Wayland
conky.config = {
    -- Window and display
    own_window = true,
    own_window_type = 'normal',
    own_window_transparent = true,
    own_window_argb_visual = true,
    own_window_argb_value = 100,
    own_window_hints = 'undecorated,below,sticky,skip_taskbar,skip_pager',
    
    -- The key to fixing drawing issues
    double_buffer = true,
    
    -- Appearance
    alignment = 'top_right', -- This is the key setting for the right side
    background = false,
    border_width = 1,
    draw_borders = false,
    draw_graph_borders = true,
    draw_outline = false,
    draw_shades = false,
    gap_x = 10,
    gap_y = 10,
    minimum_width = 250,
    
    -- Text and data
    font = 'Sans:size=10',
    default_color = 'white',
    uppercase = false,
    use_spacer = 'none',
    use_xft = true,
    
    -- Refresh interval
    update_interval = 1.0,
    
    -- Other settings
    cpu_avg_samples = 2,
    net_avg_samples = 2,
    no_buffers = true,
}

-- The text block to be displayed
conky.text = [[
${font Sans-Bold:size=12}TEMPERATURES${font}
$hr
${color grey}CPU Package:${color} ${hwmon 5 temp 1}°C
${color grey}SSD Composite:${color} ${hwmon 3 temp 1}°C
${color grey}IWlWiFi:${color} ${hwmon 6 temp 1}°C
${color grey}PCH Skylake:${color} ${hwmon 4 temp 1}°C
${color grey}ACPI Zone:${color} ${hwmon 1 temp 1}°C

${font Sans-Bold:size=12}MEMORY${font}
$hr
${color grey}RAM Usage:${color} $memperc% ${alignr}${membar 8,60}
${memgraph 15,245 FFFFFF FFFFFF -l}
${color grey}Swap Usage:${color} $swapperc% ${alignr}${swapbar 8,60}
${swapgraph 15,245 FFFFFF FFFFFF -l}
${color grey}RAM:${color} ${color} $mem/${color} $memmax
${color grey}Swap:${color} ${color} $swap/${color} $swapmax

${font Sans-Bold:size=12}STORAGE${font}
$hr
${color grey}Root:${color} ${fs_used_perc /}% ${alignr}${fs_bar 8,60 /}
${color grey}Root Free:${color} ${fs_free /}
${color grey}Home:${color} ${fs_used_perc /home}% ${alignr}${fs_bar 8,60 /home}
${color grey}Home Free:${color} ${fs_free /home}
${color grey}Disk I/O Read:${color} ${diskio_read /dev/nvme0n1}
${color grey}Disk I/O Write:${color} ${diskio_write /dev/nvme0n1}
${color grey}Total Read:${color} ${execi 60 iostat -d nvme0n1 | grep nvme0n1 | awk '{printf "%.2f", $6/1024}'} MiB
${color grey}Total Write:${color} ${execi 60 iostat -d nvme0n1 | grep nvme0n1 | awk '{printf "%.2f", $7/1024}'} MiB

${font Sans-Bold:size=12}NETWORK${font}
$hr
${color grey}Local IP:${color} ${addr wlp2s0} ${alignr}
${color grey}Public IP:${color} ${execi 3600 curl -s ipinfo.io/ip}
${color grey}Signal Strength:${color} ${wireless_essid wlp2s0} ${alignr}${wireless_link_qual_perc wlp2s0}%
${color grey}Frequency:${color} ${execi 60 iw dev wlp2s0 link | grep "freq" | awk '{print $2 " MHz"}'}
${color grey}Wi-Fi Standard:${color} ${execi 60 iw dev wlp2s0 link | awk '/freq/ {if ($2 > 5000) print "Wi-Fi 5/6/6E/7 (5 GHz)"; else print "Wi-Fi 4 (2.4 GHz)"}'}
${color grey}Down:${color} ${downspeed wlp2s0} ${alignr}Total: ${totaldown wlp2s0}
${color grey}Up:${color} ${upspeed wlp2s0} ${alignr}Total: ${totalup wlp2s0}
${color grey}Upload Graph:${color} ${alignr}${upspeedgraph wlp2s0 15,100}
${color grey}Download Graph:${color} ${alignr}${downspeedgraph wlp2s0 15,100}

${font Sans-Bold:size=12}WIRELESS PERIPHERALS${font}
$hr
${color grey}Bluetooth Devices:${color}
${execi 60 bluetoothctl devices Paired | awk '{ print $2 }' | xargs -I {} sh -c 'bluetoothctl info {} | grep -q "Connected: yes" && bluetoothctl info {} | grep "Name" | awk "{\$1=\"\"; print}" | sed "s/^ //; s/Name: //"'}
${color grey}USB Wireless Devices:${color}
${execi 60 lsusb | grep -i 'wireless\\|receiver' | sed 's/.*: //'}
]]
EOF

# Conky configuration for multimedia
cat > ~/.conkyrc_multimedia << EOF
-- Conky settings for multimedia controls
conky.config = {
    -- Window and display
    own_window = true,
    own_window_type = 'normal',
    own_window_transparent = true,
    own_window_argb_visual = true,
    own_window_argb_value = 100,
    own_window_hints = 'undecorated,below,sticky,skip_taskbar,skip_pager',
    
    -- The key to fixing drawing issues
    double_buffer = true,
    
    -- Appearance
    alignment = 'top_right', -- This will need to be adjusted for multimedia
    background = false,
    border_width = 1,
    draw_borders = false,
    draw_graph_borders = true,
    draw_outline = false,
    draw_shades = false,
    gap_x = 10,
    gap_y = 300, -- Adjusted gap_y to move it below the right conky
    minimum_width = 250,
    
    -- Text and data
    font = 'Sans:size=10',
    default_color = 'white',
    uppercase = false,
    use_spacer = 'none',
    use_xft = true,
    
    -- Refresh interval
    update_interval = 1.0,
    
    -- Other settings
    cpu_avg_samples = 2,
    net_avg_samples = 2,
    no_buffers = true,
}

-- The text block to be displayed
conky.text = [[
${font Sans-Bold:size=12}MULTIMEDIA${font}
$hr
${color grey}Now Playing:${color} ${mpd_title}
${color grey}Artist:${color} ${mpd_artist}
${color grey}Album:${color} ${mpd_album}
${color grey}File:${color} ${mpd_file}

${color grey}Volume:${color} ${execi 1 amixer get Master | grep "Front Left:" | awk -F'[][]' '{print $2}'}
]]
EOF


# --- Step 4: Start Conky instances ---
echo "Step 4: Starting Conky..."
killall conky
conky -c ~/.conkyrc_left &
conky -c ~/.conkyrc_right &
conky -c ~/.conkyrc_multimedia &

echo "Conky setup is complete and Conky is now running."
echo "You may need to adjust the gap_y value in ~/.conkyrc_multimedia to place it correctly on your desktop."
