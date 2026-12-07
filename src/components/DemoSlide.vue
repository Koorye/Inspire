<script setup>
/**
 * One demo clip. The poster is all that is fetched until the clip is near the
 * viewport; then the MP4 address is attached and playback starts automatically.
 * Offscreen clips pause and rewind. Click (or tap) toggles playback.
 */
import { nextTick, onBeforeUnmount, onMounted, ref } from 'vue'

const props = defineProps({
  label: { type: String, required: true },
  clip: { type: String, required: true },
  ours: { type: Boolean, default: false },
  wide: { type: Boolean, default: false },
  square: { type: Boolean, default: false },
})

const videoEl = ref(null)
const loaded = ref(false)

const src = props.clip
const poster = props.clip.replace(/\.mp4$/i, '.jpg')
const reducedMotion =
  typeof window !== 'undefined' &&
  window.matchMedia?.('(prefers-reduced-motion: reduce)')?.matches

let observer = null

const ensureLoaded = async () => {
  if (loaded.value) return
  loaded.value = true
  await nextTick()
}

const play = async () => {
  await ensureLoaded()
  videoEl.value?.play().catch(() => {})
}

const pause = () => {
  const video = videoEl.value
  if (!video) return
  video.pause()
  try {
    video.currentTime = 0
  } catch {
    /* no seekable frame yet; staying paused is enough */
  }
}

const toggle = async () => {
  const video = videoEl.value
  if (!video) return
  if (video.paused) await play()
  else video.pause()
}

onMounted(() => {
  if (reducedMotion || typeof IntersectionObserver === 'undefined') return
  observer = new IntersectionObserver(
    ([entry]) => {
      if (entry.isIntersecting) play()
      else pause()
    },
    { rootMargin: '120px 0px', threshold: 0.15 },
  )
  observer.observe(videoEl.value)
})

onBeforeUnmount(() => {
  observer?.disconnect()
  observer = null
})
</script>

<template>
  <p class="demo__name" :class="{ 'is-ours': ours }">
    <span class="demo__dot" aria-hidden="true"></span>{{ label }}
  </p>
  <div class="demo__media" :class="{ 'demo__media--wide': wide, 'demo__media--square': square }">
    <video
      ref="videoEl"
      :src="loaded ? src : undefined"
      :poster="poster"
      muted
      loop
      playsinline
      preload="none"
      :aria-label="label"
      @click="toggle"
    ></video>
  </div>
</template>
