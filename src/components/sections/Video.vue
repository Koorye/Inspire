<script setup>
// public assets are addressed through BASE_URL so the page also works
// when it is deployed under a repository sub-path such as /Inspire/.
// Phones get a 960px cut; the desktop cut is 1280px for the 960px frame.
const smallScreen =
  typeof window !== 'undefined' && window.matchMedia('(max-width: 700px)').matches
const videoSrc =
  import.meta.env.BASE_URL + (smallScreen ? 'Inspire-960.mp4' : 'Inspire.mp4')
const videoPoster = import.meta.env.BASE_URL + 'Inspire-poster.jpg'
</script>

<template>
  <figure class="fig fig--film">
    <div class="fig__frame">
      <video
        :src="videoSrc"
        :poster="videoPoster"
        autoplay
        controls
        loop
        muted
        playsinline
        preload="metadata"
        aria-label="Overview of InSpire"
      ></video>
    </div>
    <figcaption class="fig__cap">
      <span class="fig__label">Film</span>
      <span class="fig__text">
        InSpire prepends a spatial question, aligns the direction answer with the predicted action, and boosts existing VLAs without extra data.
      </span>
    </figcaption>
  </figure>
</template>

<style scoped>
video {
  aspect-ratio: 16 / 9;
  width: 100%;
  display: block;
  background: #0e1822;
}
</style>
