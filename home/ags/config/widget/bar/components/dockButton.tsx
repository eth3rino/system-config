import DockBattery from "./dockComponents/dockBattery"
import DockNetwork from "./dockComponents/dockNetwork"

export default function DockButton() {
  return (
    <box>
      <DockNetwork />
      <DockBattery />
    </box>
  )
}
