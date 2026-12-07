<script setup>
/**
 * One demo block: a compact 2×2 grid of scenario pairs. Each pair is always
 * Baseline / +PCD, so nothing can drift apart when the page reflows.
 */
import DemoSlide from './DemoSlide.vue'

defineProps({
  title: { type: String, required: true },
  subtitle: { type: String, required: true },
  meta: { type: String, default: '' },
  oursLabel: { type: String, default: '+ PCD' },
  pairs: { type: Array, required: true },
})
</script>

<template>
  <div class="demo-grid">
    <div class="subhead">
      <h3>{{ title }} <span class="subhead__part">· {{ subtitle }}</span></h3>
      <p class="subhead__meta">{{ meta }}</p>
    </div>

    <div class="pair-grid">
      <article v-for="pair in pairs" :key="pair.task" class="pair">
        <h4 class="pair__task">{{ pair.task }}</h4>
        <div class="pair__media">
          <div class="pair__clip">
            <DemoSlide label="Baseline" :clip="pair.baseline" :wide="pair.wide" :square="pair.square" />
          </div>
          <div class="pair__clip">
            <DemoSlide :label="oursLabel" :clip="pair.ours" :wide="pair.wide" :square="pair.square" ours />
          </div>
        </div>
      </article>
    </div>
  </div>
</template>

<style scoped>
.demo-grid {
  margin-top: 2.2rem;
}

.pair-grid {
  display: grid;
  grid-template-columns: repeat(2, minmax(0, 1fr));
  gap: 1.9rem 1.7rem;
}

.pair {
  min-width: 0;
}

.pair__task {
  margin: 0 0 0.55rem;
  padding-bottom: 0.4rem;
  border-bottom: 1px solid var(--line);
  color: var(--ink);
  font-family: var(--ff-display);
  font-size: 0.92rem;
  font-weight: 500;
  letter-spacing: -0.01em;
  line-height: 1.35;
}

.pair__media {
  display: grid;
  grid-template-columns: repeat(2, minmax(0, 1fr));
  gap: 0.6rem;
}

.pair__clip {
  min-width: 0;
}

@media (max-width: 700px) {
  .pair-grid {
    grid-template-columns: minmax(0, 1fr);
    gap: 1.6rem;
  }
}
</style>
