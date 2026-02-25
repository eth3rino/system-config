import app from "ags/gtk4/app"
import Astal from "gi://Astal?version=4.0"
import Gdk from "gi://Gdk?version=4.0"
import Workspaces from "./components/workspaces"
import DockButton from "./components/dockButton"

export default function Bar(gdkmonitor: Gdk.Monitor) {
  const { TOP, LEFT, RIGHT } = Astal.WindowAnchor

  return (
    <window
      visible
      name="bar"
      class="bar"
      gdkmonitor={gdkmonitor}
      exclusivity={Astal.Exclusivity.EXCLUSIVE}
      anchor={TOP | LEFT | RIGHT}
      application={app}
    >
      <centerbox class={"centerbox"}>
        <box $type="start" class="centerbox-start"></box>
        <box $type="center" class="centerbox-center">
          <Workspaces />
        </box>
        <box $type="end" class="centerbox-end">
          <DockButton />
        </box>
      </centerbox>
    </window>
  )
}
