import { Gtk } from "ags/gtk4"
import AstalHyprland from "gi://AstalHyprland?version=0.1"
import { Accessor, createBinding, For } from "gnim"

export default function Workspaces() {
  const hypr = AstalHyprland.get_default()
  const workspaces = createBinding(hypr, "workspaces")
  const focusedWorkspace = createBinding(hypr, "focusedWorkspace")
  const filteredWorkspaces = workspaces.as((wss) =>
    wss
      .filter((ws) => !(ws.id >= -99 && ws.id <= -2))
      .sort((a, b) => a.id - b.id),
  )

  return (
    <box spacing={5} class={"workspaces"}>
      <For each={filteredWorkspaces}>
        {(workspace) => {
          const className = focusedWorkspace(
            (fw) =>
              `workspace-button ${fw.id == workspace.id ? "focused" : ""}`,
          )
          return (
            <button
              onClicked={() => workspace.focus()}
              class={className}
              valign={Gtk.Align.CENTER}
            ></button>
          )
        }}
      </For>
    </box>
  )
}
