import AstalBattery from "gi://AstalBattery?version=0.1"
import { createBinding, With } from "ags"

export default function DockBattery() {
  const battery = AstalBattery.get_default()
  const batteryPercentage = createBinding(battery, "percentage")
  const batteryIcon = createBinding(battery, "batteryIconName")

  return (
    <box>
      <With value={batteryPercentage}>
        {(batteryPercentage) => (
          <label label={`%${Math.round(batteryPercentage * 100)}`} />
        )}
      </With>
      <With value={batteryIcon}>
        {(iconName) => <label label={iconName} />}
      </With>
    </box>
  )
}
