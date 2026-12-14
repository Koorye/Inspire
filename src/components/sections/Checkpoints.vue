<script setup>
/**
 * Where the weights live. The table mirrors the checkpoint table in the
 * repository README so the two stay in step.
 */
import SectionHead from '../SectionHead.vue'

const ORG_URL = 'https://huggingface.co/koorye'
const DATASET_URL = 'https://huggingface.co/datasets/koorye/libero-90'

const checkpoints = [
  { model: 'MiniVLA', data: 'LIBERO-90', repo: 'minivla-libero-90' },
  { model: 'InSpireVLA', data: 'LIBERO-90', repo: 'minivla-inspire-libero-90' },
  {
    model: 'InSpireVLA',
    data: 'LIBERO-10 · Goal · Object · Spatial',
    repo: 'minivla-inspire-libero-union4',
  },
]
</script>

<template>
  <section id="checkpoints" class="sec">
    <SectionHead
      index="07"
      kicker="Checkpoints"
      title="Weights and data"
      lede="The trained VLA policies, released on Hugging Face together with the LIBERO-90 dataset they were built on."
    />

    <div class="ckpt-wrap">
      <table class="ckpt">
        <thead>
          <tr>
            <th scope="col">Model</th>
            <th scope="col">Training data</th>
            <th scope="col">Checkpoint</th>
          </tr>
        </thead>
        <tbody>
          <tr v-for="item in checkpoints" :key="item.repo">
            <td class="ckpt__model">{{ item.model }}</td>
            <td class="ckpt__data">{{ item.data }}</td>
            <td class="ckpt__link">
              <a :href="`${ORG_URL}/${item.repo}`" target="_blank" rel="noopener noreferrer">
                {{ item.repo }}
                <svg viewBox="0 0 16 16" aria-hidden="true">
                  <path d="M6 3h7v7M13 3 4 12" fill="none" stroke="currentColor" stroke-width="1.5"
                    stroke-linecap="round" stroke-linejoin="round" />
                </svg>
              </a>
            </td>
          </tr>
        </tbody>
      </table>
    </div>

    <p class="ckpt__foot">
      The training split is mirrored as
      <a :href="DATASET_URL" target="_blank" rel="noopener noreferrer">koorye/libero-90</a>;
      every checkpoint and dataset lives under
      <a :href="ORG_URL" target="_blank" rel="noopener noreferrer">huggingface.co/koorye</a>.
    </p>
  </section>
</template>

<style scoped>
.ckpt-wrap {
  overflow-x: auto;
}

.ckpt {
  width: 100%;
  border-collapse: collapse;
  border-top: 1px solid var(--line-strong);
  border-bottom: 1px solid var(--line-strong);
  text-align: left;
}

.ckpt th {
  padding: 0.5rem 1rem 0.5rem 0;
  border-bottom: 1px solid var(--line);
  color: var(--ink-mute);
  font-family: var(--ff-sans);
  font-size: 0.7rem;
  font-weight: 500;
  letter-spacing: 0.13em;
  text-transform: uppercase;
  white-space: nowrap;
}

.ckpt td {
  padding: 0.9rem 1rem 0.9rem 0;
  border-bottom: 1px solid var(--line);
  color: var(--ink-body);
  font-size: 0.9rem;
  line-height: 1.5;
  vertical-align: baseline;
}

.ckpt tbody tr:last-child td {
  border-bottom: 0;
}

.ckpt__model {
  color: var(--ink);
  font-weight: 500;
  white-space: nowrap;
}

.ckpt__data {
  color: var(--ink-soft);
}

.ckpt__link a {
  display: inline-flex;
  align-items: center;
  gap: 0.32rem;
  color: var(--accent);
  font-family: var(--ff-mono);
  font-size: 0.8rem;
}

.ckpt__link a:hover {
  text-decoration: underline;
  text-underline-offset: 2px;
}

.ckpt__link svg {
  width: 11px;
  height: 11px;
  flex-shrink: 0;
}

.ckpt__foot {
  margin: 1rem 0 0;
  color: var(--ink-mute);
  font-size: 0.8rem;
  line-height: 1.65;
}

.ckpt__foot a {
  color: var(--accent);
}

.ckpt__foot a:hover {
  text-decoration: underline;
  text-underline-offset: 2px;
}

@media (max-width: 640px) {
  .ckpt td,
  .ckpt th {
    padding-right: 0.75rem;
    font-size: 0.85rem;
  }
}
</style>
