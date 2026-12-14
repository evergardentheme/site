console.debug('[main] init');

// clipboard =============================================================================

async function writeClipboardText(text) {
  try {
    await navigator.clipboard.writeText(text);
  } catch (error) {
    console.error(error.message);
  }
}

function copyhex(event) {
  event.preventDefault();

  const label = event.currentTarget.querySelector('label');
  const hex = label.innerText;
  writeClipboardText(hex);
  label.innerText = "copied!";
  setTimeout(() => {
    label.innerText = hex;
  }, 1000);
}

document.querySelectorAll(".copy").forEach(elem => {
  elem.addEventListener('click', copyhex)
})

// drawer ================================================================================

const drawercontentelem = document.querySelector("#drawer-content");

const drawerisopen = () => drawercontentelem.getAttribute("open") == "true";

const toggledrawer = (enable) => {
  if (enable == undefined) enable = !drawerisopen();
  console.debug(`[drawer] toggle! (${enable})`)

  drawercontentelem.setAttribute("open", enable);
}

let currenttoggle = null

document.querySelectorAll("#drawer-toggles input[type=radio]").forEach(elem => {
  if (elem.checked && currenttoggle == null)
    currenttoggle = elem

  elem.addEventListener('change', (e) => {
    currenttoggle = e.target
  })

  elem.addEventListener('click', (e) => {
    const drawerswitched = currenttoggle != e.target

    if (drawerswitched) return toggledrawer(true);
    toggledrawer()
  })
})

// ports callout =========================================================================

const calloutelem = document.querySelector("#ports-callout");

document.querySelector("#ports-toggle").addEventListener("change", (event) => {
  if (!event.currentTarget.checked) return;
  sessionStorage.setItem("ports-opened", 1);
  calloutelem.style.opacity = 0;
})
if (sessionStorage.getItem("ports-opened")) calloutelem.style.opacity = 0;

// scroll ================================================================================

const updateToggle = (delta) => {
  if (drawerisopen()) {
    if (delta <= 0 && drawercontentelem.scrollTop === 0) toggledrawer(false);
  } else {
    if (delta > 0 && document.body.scrollTop === document.body.scrollTopMax) toggledrawer(true);
  }
};

let ticking = false;

document.addEventListener("wheel", (event) => {
  if (!ticking) {
    setTimeout(() => {
      updateToggle(event.deltaY);
      ticking = false;
    }, 20);

    ticking = true;
  }
})

document.addEventListener("keydown", (event) => {
  switch (event.key) {
    case "PageDown":
    case "ArrowDown":
      toggledrawer(true);
      break;

    case "PageUp":
    case "ArrowUp":
      if (drawercontentelem.scrollTop === 0) toggledrawer(false);
      break;
  }
})
