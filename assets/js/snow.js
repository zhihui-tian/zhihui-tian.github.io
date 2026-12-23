// Falling snow drawn on <canvas id="snow"> (see _includes/snow.html).
// A page turns it on with "snow: true" in its front matter.
(() => {
  if (matchMedia('(prefers-reduced-motion: reduce)').matches) return;
  const c = document.getElementById('snow'), ctx = c.getContext('2d');
  const N = 180;                       // 雪花数量
  let w, h, flakes = [];
  const make = (y) => ({
    x: Math.random() * w,
    y: y ?? Math.random() * h,
    r: 1 + Math.random() * 2,          // 大小
    vy: 0.2 + Math.random() * 0.5,     // 下落速度
    vx: -0.15 + Math.random() * 0.3,   // 横向漂移
    a: 0.35 + Math.random() * 0.45     // 透明度
  });
  function resize() {
    const d = devicePixelRatio || 1;
    w = innerWidth; h = innerHeight;
    c.width = w * d; c.height = h * d;
    ctx.setTransform(d, 0, 0, d, 0, 0);
  }
  function tick() {
    ctx.clearRect(0, 0, w, h);
    for (const f of flakes) {
      f.x += f.vx; f.y += f.vy;
      if (f.y > h + 5) Object.assign(f, make(-5));
      if (f.x < -5) f.x = w + 5; else if (f.x > w + 5) f.x = -5;
      ctx.globalAlpha = f.a;
      ctx.fillStyle = '#9db8e8';       // 淡蓝色
      ctx.beginPath();
      ctx.ellipse(f.x, f.y, f.r * 1.3, f.r * 0.8, 0.5, 0, Math.PI * 2);
      ctx.fill();
    }
    requestAnimationFrame(tick);
  }
  resize();
  addEventListener('resize', resize);
  flakes = Array.from({ length: N }, () => make());
  tick();
})();
