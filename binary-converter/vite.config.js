import { defineConfig } from 'vite'

// 이 설정 파일이 있는 폴더(= binary-converter)가 곧 vite 의 root 이므로
// 같은 폴더의 index.html 이 웹서버의 메인 페이지(/)가 된다.
export default defineConfig({
  // 빌드 결과를 어디에 올려도 동작하도록 상대 경로를 쓴다
  // (GitHub Pages 처럼 하위 경로에 배포할 때 필요)
  base: './',

  server: {
    port: 8061,
    open: true,      // npm start 하면 브라우저가 자동으로 열린다
    strictPort: false
  },

  preview: {
    port: 8061,
    open: true
  },

  build: {
    // binary-converter/dist 에 결과물이 만들어진다
    outDir: 'dist',
    emptyOutDir: true
  }
})
