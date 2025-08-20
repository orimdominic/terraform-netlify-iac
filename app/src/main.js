const randomContent = import.meta.env.VITE_CONTENT || "If this text appears, trigger a manual deployment on Netlify to view the correct content"
document.getElementById("randomised_content").textContent = randomContent

const titleSuffix = import.meta.env.VITE_TITLE || ""
document.title = titleSuffix ? `${document.title} - ${titleSuffix}`: document.title
document.getElementById("title").textContent = document.title
