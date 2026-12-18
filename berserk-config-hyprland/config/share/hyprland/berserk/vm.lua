-- BerserkArch: virtual machine detection and fixes for Hyprland.
--
-- Loaded by init.lua with `local vm = require("berserk.vm")`.
-- On bare metal every check is false and nothing here changes anything.
--
-- What it handles:
--   * Cursor: virtual GPUs (vmwgfx, virtio-gpu, qxl, bochs) expose no usable
--     hardware cursor plane, so the cursor is always composited in software.
--   * Render cost: with a software cursor every pointer move redraws the
--     scene, so blur and shadows make the pointer feel slow and delayed.
--   * vmwgfx (VirtualBox VMSVGA, VMware SVGA): GPU-rendered clients such as
--     kitty hand Hyprland buffers it rejects ("wl_surface.attach: invalid
--     arguments") and crash on start. Those clients are started with software
--     GL. This must NOT be set with hl.env: that also reaches Hyprland's own
--     renderer, which then fails ("Can't create renderer") and the whole
--     session falls back to slow rendering.
--   * Guest agents (clipboard, resize, drag and drop) for the detected hypervisor.

local M = {
    virt   = "none", -- systemd-detect-virt --vm: oracle, vmware, kvm, qemu, microsoft, ...
    driver = "",     -- kernel driver of the primary DRM card
}

local probe = io.popen([[
    v=$(systemd-detect-virt --vm 2>/dev/null); printf '%s\n' "${v:-none}"
    for c in /sys/class/drm/card[0-9]; do
        [ -e "$c/device/driver" ] && basename "$(readlink -f "$c/device/driver")" && break
    done
]])
if probe then
    M.virt   = probe:read("*l") or "none"
    M.driver = probe:read("*l") or ""
    probe:close()
end

local virtual_gpus = { vmwgfx = true, virtio_gpu = true, qxl = true, bochs = true, cirrus = true, vboxvideo = true }

M.is_vm          = M.virt ~= "none" and M.virt ~= ""
M.virtual_gpu    = virtual_gpus[M.driver] == true
M.software_gl    = M.driver == "vmwgfx"
M.lightweight    = M.is_vm or M.virtual_gpu

-- Prefix a command so that it renders with software GL where the GPU can't.
function M.wrap(cmd)
    if M.software_gl then
        return "env LIBGL_ALWAYS_SOFTWARE=1 " .. cmd
    end
    return cmd
end

function M.apply()
    if not M.lightweight then return end

    hl.config({
        cursor = {
            no_hardware_cursors = true,
        },
        decoration = {
            blur   = { enabled = false },
            shadow = { enabled = false },
        },
    })

    hl.on("hyprland.start", function()
        if M.virt == "oracle" then
            hl.exec_cmd("command -v VBoxClient-all >/dev/null && VBoxClient-all")
        elseif M.virt == "vmware" then
            hl.exec_cmd("command -v vmware-user-suid-wrapper >/dev/null && vmware-user-suid-wrapper")
        elseif M.virt == "kvm" or M.virt == "qemu" then
            hl.exec_cmd("command -v spice-vdagent >/dev/null && spice-vdagent")
        end
    end)
end

return M
