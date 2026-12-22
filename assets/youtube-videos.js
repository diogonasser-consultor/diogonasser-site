(function () {
  document.addEventListener("click", function (e) {
    var btn = e.target.closest && e.target.closest(".dn-yt-playbtn");
    if (!btn) return;
    var id = btn.getAttribute("data-yt");
    var frame = btn.parentNode;
    var iframe = document.createElement("iframe");
    iframe.src = "https://www.youtube-nocookie.com/embed/" + id + "?autoplay=1";
    iframe.title = btn.getAttribute("data-title") || "Vídeo";
    iframe.allow = "accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture";
    iframe.allowFullscreen = true;
    frame.innerHTML = "";
    frame.appendChild(iframe);
  });
})();
