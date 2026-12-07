<script setup>
import motivation from '../mds/motivation.mdx'
import SectionHead from '../SectionHead.vue'

const base = import.meta.env.BASE_URL
</script>

<template>
  <section id="motivation" class="sec">
    <SectionHead
      index="04"
      kicker="Motivation"
      title="Spatial reasoning is the missing cue"
      lede="VLAs map observations straight to actions, so they can learn a shortcut that does not survive a change of scene."
    />

    <figure class="fig">
      <div class="fig__frame">
        <img
          :src="base + 'motivation.webp'"
          alt="Spurious correlations in VLA policies and the InSpire idea"
          width="1347"
          height="610"
          loading="lazy"
          decoding="async"
        />
      </div>
      <figcaption class="fig__cap">
        <span class="fig__label">Fig. 02</span>
        <span class="fig__text">
          Direct observation-to-action mapping versus the spatial-reasoning bridge that InSpire
          adds between the instruction and the action.
        </span>
      </figcaption>
    </figure>

    <div class="prose">
      <motivation />
    </div>
  </section>
</template>
