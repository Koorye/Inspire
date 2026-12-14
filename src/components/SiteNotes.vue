<script setup>
/**
 * The notes rail: the right-hand counterpart of the contents.
 *
 * It glosses the vocabulary a section has just used. It follows the section
 * rather than the scroll position, so it reads as part of the page's typography
 * — no card, no fill, no rule beyond the hairline under its heading.
 */
import { computed } from 'vue'
import { useActiveSection } from '@/composables/useActiveSection'
import { useHeroVisible } from '@/composables/useHeroVisible'

const props = defineProps({
  sections: { type: Array, required: true },
})

const notes = {
  demos: [
    {
      term: 'InSpire',
      gloss: 'A prompt-and-alignment plugin that adds intrinsic spatial reasoning to autoregressive VLAs.',
    },
    {
      term: 'miniVLA-VQ',
      gloss: 'A compact VLA baseline used for the LIBERO and CALVIN demonstrations.',
    },
    {
      term: 'π₀-FAST',
      gloss: 'A fast autoregressive VLA policy, used as the real-world backbone.',
    },
    {
      term: 'LIBERO',
      gloss: 'A lifelong robot-learning benchmark with Goal, Object, Spatial and Long-10 task suites.',
    },
  ],
  poster: [
    {
      term: 'ICRA 2026',
      gloss: 'The paper is published at ICRA 2026; the poster compresses the method and evidence.',
    },
    {
      term: 'Plugin',
      gloss: 'InSpire changes the prompt and the alignment target, not the weights of the VLA.',
    },
  ],
  abstract: [
    {
      term: 'VLA',
      gloss: 'A vision-language-action model that maps an instruction and an observation to low-level actions.',
    },
    {
      term: 'Spurious correlation',
      gloss: 'A shortcut between task-irrelevant visual features and actions, learned from the training trajectories.',
    },
    {
      term: 'Spatial reasoning',
      gloss: 'Knowing where the target is relative to the robot — the cue InSpire makes the VLA state explicitly.',
    },
  ],
  motivation: [
    {
      term: 'Direct mapping',
      gloss: 'The usual observation-to-action route, which can read background and texture instead of the object.',
    },
    {
      term: 'Attention map',
      gloss: 'A visualization of where the policy looks before it predicts an action.',
    },
    {
      term: 'Distribution shift',
      gloss: 'A change of lighting, layout, viewpoint or distractors between training and test.',
    },
  ],
  method: [
    {
      term: 'Directional question',
      gloss: '“In which direction is the [object] relative to the robot?” — prepended to the instruction.',
    },
    {
      term: 'Answer vocabulary',
      gloss: 'right / left / up / down / front / back / grasped: the seven spatial answers.',
    },
    {
      term: 'Action alignment',
      gloss: 'The direction answer and the predicted action are both aligned with the ground truth.',
    },
  ],
  experiments: [
    {
      term: 'LIBERO',
      gloss: 'Four suites — Goal, Object, Spatial and Long-10 — used to test seen and unseen tasks.',
    },
    {
      term: 'CALVIN',
      gloss: 'A long-horizon tabletop benchmark; InSpire is evaluated on the ABC→D split.',
    },
    {
      term: 'Seen / unseen',
      gloss: 'Seen tasks were in the training distribution; unseen tasks change objects, goals or spatial relations.',
    },
  ],
  checkpoints: [
    {
      term: 'Checkpoint',
      gloss: 'The trained policy weights of one run, released as a tree of parameters on Hugging Face.',
    },
    {
      term: 'LIBERO-90',
      gloss: 'The 90-task LIBERO split the released InSpire models were trained on.',
    },
    {
      term: 'Union-4',
      gloss: 'One model trained across LIBERO-10, Goal, Object and Spatial instead of Long-10 alone.',
    },
  ],
  citation: [
    {
      term: 'BibTeX',
      gloss: 'The citation entry for the ICRA 2026 paper; copying it is a single click.',
    },
  ],
}

const active = useActiveSection(props.sections)
const heroVisible = useHeroVisible()

const current = computed(
  () => props.sections.find((section) => section.id === active.value) ?? props.sections[0],
)
const currentNumber = computed(() => {
  const index = props.sections.findIndex((section) => section.id === current.value?.id)
  return index >= 0 ? String(index + 1).padStart(2, '0') : ''
})
const currentNotes = computed(() => notes[active.value] ?? [])
</script>

<template>
  <aside
    class="notes"
    :data-hidden="heroVisible ? 'true' : 'false'"
    :aria-hidden="heroVisible ? 'true' : 'false'"
    aria-label="Notes"
  >
    <p class="notes__label">Notes</p>
    <p class="notes__ctx">
      <span v-if="currentNumber" class="notes__num">{{ currentNumber }}</span>
      {{ current?.label }}
    </p>

    <dl :key="active" class="notes__list">
      <div v-for="note in currentNotes" :key="note.term" class="notes__item">
        <dt class="notes__term">{{ note.term }}</dt>
        <dd class="notes__gloss">{{ note.gloss }}</dd>
      </div>
    </dl>
  </aside>
</template>

<style scoped>
.notes {
  position: fixed;
  right: max(1.25rem, calc(50% - var(--article-w) / 2 - var(--toc-w) - var(--toc-gap)));
  top: calc(var(--nav-h) + 2.8rem);
  z-index: 40;
  width: var(--toc-w);
  max-height: calc(100vh - var(--nav-h) - 3.6rem);
  overflow-y: auto;
  scrollbar-width: none;
  transition: opacity var(--dur-3) var(--ease), transform var(--dur-3) var(--ease);
}

.notes::-webkit-scrollbar {
  display: none;
}

.notes[data-hidden='true'] {
  opacity: 0;
  transform: translateY(-0.4rem);
  pointer-events: none;
}

.notes__label {
  margin: 0 0 1rem;
  color: var(--ink-mute);
  font-size: 0.6875rem;
  font-weight: 500;
  letter-spacing: 0.18em;
  text-transform: uppercase;
}

.notes__ctx {
  display: flex;
  align-items: baseline;
  gap: 0.45em;
  margin: 0;
  padding-bottom: 0.6rem;
  border-bottom: 1px solid var(--line);
  color: var(--ink-soft);
  font-family: var(--ff-mono);
  font-size: 0.66rem;
  letter-spacing: 0.1em;
  line-height: 1.4;
  text-transform: uppercase;
}

.notes__num {
  color: var(--ink-mute);
}

.notes__list {
  margin: 0.85rem 0 0;
  animation: notes-in var(--dur-2) var(--ease) both;
}

@keyframes notes-in {
  from {
    opacity: 0;
    transform: translateY(2px);
  }
  to {
    opacity: 1;
    transform: none;
  }
}

.notes__item + .notes__item {
  margin-top: 0.9rem;
}

.notes__term {
  margin: 0 0 0.16rem;
  color: var(--ink);
  font-size: var(--fs-micro);
  font-weight: 620;
  letter-spacing: -0.005em;
  line-height: 1.4;
}

.notes__gloss {
  margin: 0;
  color: var(--ink-soft);
  font-size: var(--fs-micro);
  line-height: 1.55;
  text-wrap: pretty;
}

@media (max-width: 1359px) {
  .notes {
    display: none;
  }
}

@media (prefers-reduced-motion: reduce) {
  .notes__list {
    animation: none;
  }
}
</style>
