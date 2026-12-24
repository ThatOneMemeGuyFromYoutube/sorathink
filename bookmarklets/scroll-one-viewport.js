/*
 * Scroll the current page by approximately one viewport.
 * This is ordinary browser scrolling; it does not load more content by itself.
 */
javascript:(()=>{window.scrollBy({top:Math.max(250,Math.floor(window.innerHeight*0.85)),left:0,behavior:"smooth"});})();
