# L4 Navigation design - Step 1

| Story | Screen | Route and data |
|---|---|---|
| S1 See my task list | HomeScreen | Start at Home; list is held in Home state. |
| S2 Add a task | AddScreen | Home pushes Add without arguments; Add pops Task, or null on back. |
| S3 Open a task and mark it done | DetailScreen | Home pushes Detail with Task; Detail pops true on Mark done, or null on back. |
| S4 Going back never loses my list | HomeScreen | Back pops null; Home keeps the existing list. |

Home --push(no data)--> Add --pop(Task / null on back)--> Home
Home --push(Task via constructor)--> Detail --pop(true / null on back)--> Home
