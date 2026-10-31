// Opens and closes dialogs: data-dialog-open="<id>" on a trigger, data-dialog-close inside the dialog.
document.addEventListener("click", (event) => {
  const opener = event.target.closest("[data-dialog-open]")
  if (opener) {
    document.getElementById(opener.dataset.dialogOpen)?.showModal()
    return
  }

  const closer = event.target.closest("[data-dialog-close]")
  if (closer) {
    closer.closest("dialog")?.close()
    return
  }

  // A click on the backdrop lands on the dialog element itself.
  if (event.target instanceof HTMLDialogElement) event.target.close()
})

// Fills in each color swatch's value from the stylesheet, so the page can't drift from the tokens.
document.addEventListener("DOMContentLoaded", () => {
  const styles = getComputedStyle(document.documentElement)
  document.querySelectorAll("[data-token]").forEach((element) => {
    element.textContent = styles.getPropertyValue(element.dataset.token).trim()
  })
})
