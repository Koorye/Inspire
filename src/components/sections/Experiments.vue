<script setup>
import SectionHead from '../SectionHead.vue'
import realExperiment from '../mds/experiment_real.mdx'
import liberoExperiment from '../mds/experiment_libero.mdx'
import calvinExperiment from '../mds/experiment_calvin.mdx'
import attentionExperiment from '../mds/attention.mdx'

const base = import.meta.env.BASE_URL
</script>

<template>
  <section id="experiments" class="sec">
    <SectionHead
      index="06"
      kicker="Experiments"
      title="What it buys, and where"
      lede="LIBERO, CALVIN and real-world manipulation, on top of two VLA backbones — with no extra data."
    />

    <p class="experiments__intro">
      We evaluate InSpire on LIBERO seen and unseen tasks, CALVIN ABC→D, and real-world
      manipulation with miniVLA-VQ and π₀-FAST. The plugin only changes the prompt and the
      alignment target; the backbone weights, data and training budget are unchanged.
    </p>

    <div class="exp">
      <div class="subhead">
        <h3>Real world</h3>
        <p class="subhead__meta">π₀-FAST · seen + unseen</p>
      </div>
      <figure class="fig">
        <div class="fig__frame">
          <img
            :src="base + 'real_results.webp'"
            alt="Real-world success rates and per-step time cost with and without InSpire"
            width="1103"
            height="929"
            loading="lazy"
            decoding="async"
          />
        </div>
        <figcaption class="fig__cap">
          <span class="fig__label">Fig. 04</span>
          <div class="fig__text"><realExperiment /></div>
        </figcaption>
      </figure>
    </div>

    <div class="exp">
      <div class="subhead">
        <h3>LIBERO</h3>
        <p class="subhead__meta">miniVLA-VQ · π₀-FAST</p>
      </div>
      <figure class="fig">
        <div class="fig__frame">
          <img
            :src="base + 'libero_results.webp'"
            alt="LIBERO success rates with and without InSpire"
            width="1297"
            height="480"
            loading="lazy"
            decoding="async"
          />
        </div>
        <figcaption class="fig__cap">
          <span class="fig__label">Fig. 05</span>
          <div class="fig__text"><liberoExperiment /></div>
        </figcaption>
      </figure>
    </div>

    <div class="exp">
      <div class="subhead">
        <h3>CALVIN</h3>
        <p class="subhead__meta">ABC→D</p>
      </div>
      <figure class="fig">
        <div class="fig__frame">
          <img
            :src="base + 'calvin_results.webp'"
            alt="CALVIN ABC to D success rates with and without InSpire"
            width="1962"
            height="363"
            loading="lazy"
            decoding="async"
          />
        </div>
        <figcaption class="fig__cap">
          <span class="fig__label">Fig. 06</span>
          <div class="fig__text"><calvinExperiment /></div>
        </figcaption>
      </figure>
    </div>

    <div class="exp">
      <div class="subhead">
        <h3>Attention maps</h3>
        <p class="subhead__meta">miniVLA-VQ</p>
      </div>
      <figure class="fig">
        <div class="fig__frame">
          <img
            :src="base + 'attention.webp'"
            alt="Attention maps of miniVLA-VQ with and without InSpire"
            width="990"
            height="820"
            loading="lazy"
            decoding="async"
          />
        </div>
        <figcaption class="fig__cap">
          <span class="fig__label">Fig. 07</span>
          <div class="fig__text"><attentionExperiment /></div>
        </figcaption>
      </figure>
    </div>

    <div class="findings">
      <div class="subhead">
        <h3>What the numbers say</h3>
        <p class="subhead__meta">Two backbones · three settings</p>
      </div>
      <div class="prose findings__copy">
        <p>
          <strong>Two backbones, one plugin.</strong> InSpire improves both miniVLA-VQ and π₀-FAST
          on LIBERO, with the largest gains on unseen tasks (+10%) while still lifting seen tasks
          (+6.2%). The backbone, training data and budget stay unchanged.
        </p>
        <p>
          <strong>Beyond one benchmark.</strong> The same intervention carries to CALVIN ABC→D and
          to real-world seen and unseen tasks. Attention maps show the policy moving away from
          background cues and toward the manipulated object.
        </p>
        <p>
          <strong>A plugin, not a retrain.</strong> Only the prompt and the alignment target change;
          there is no extra data and no interaction with another large model.
        </p>
      </div>
    </div>
  </section>
</template>

<style scoped>
.experiments__intro {
  margin: 0;
  color: var(--ink-body);
  font-size: var(--fs-lead);
  line-height: 1.62;
}

.exp {
  margin-top: 2.5rem;
}

.findings {
  margin-top: 2.8rem;
}

.findings__copy {
  margin-top: 0.4rem;
}

.findings__copy p {
  margin-bottom: 1em;
}
</style>
