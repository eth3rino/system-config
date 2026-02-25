import AstalNetwork from "gi://AstalNetwork?version=0.1"
import { createBinding, createComputed, With } from "gnim"

const network = AstalNetwork.get_default()

export default function DockNetwork() {
  const network = AstalNetwork.get_default()
  const wifi = createBinding(network, "wifi")
  const wired = createBinding(network, "wired")
  const icon = wired((wd) => {
    if (wd && wd.iconName) return wd.iconName

    const w = wifi.get()
    if (w) return w.iconName
    else return "OFFLINE"
  })

  return (
    <box>
      <With value={icon}>{(icon) => <label label={icon} />}</With>
    </box>
  )
}
