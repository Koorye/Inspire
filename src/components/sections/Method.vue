<script setup>
import method from '../mds/method.mdx'
import SectionHead from '../SectionHead.vue'

const base = import.meta.env.BASE_URL
</script>

<template>
  <section id="method" class="sec">
    <SectionHead
      index="05"
      kicker="Method"
      title="Ask where, then align"
      lede="InSpire turns the missing spatial relation into a question the VLA already knows how to answer."
    />

    <figure class="fig">
      <div class="fig__frame">
        <img
          :src="base + 'method.webp'"
          alt="Overview of the InSpire prompt and action-alignment pipeline"
          width="1912"
          height="653"
          loading="lazy"
          decoding="async"
        />
      </div>
      <figcaption class="fig__cap">
        <span class="fig__label">Fig. 03</span>
        <span class="fig__text">
          The spatial question is prepended to the instruction; the direction answer and the
          predicted action are aligned with the ground truth. No extra data and no external
          large model are needed.
        </span>
      </figcaption>
    </figure>

    <div class="prose method__prose">
      <method />
    </div>

    <ol class="method-steps">
      <li>
        <span class="method-steps__n">01</span>
        <b>Ask</b>
        Prepend “In which direction is the [object] relative to the robot?” to the language
        instruction. The VLA already sees the object; the question forces it to name the relation.
      </li>
      <li>
        <span class="method-steps__n">02</span>
        <b>Answer</b>
        The model answers with one of right, left, up, down, front, back or grasped — a compact
        spatial vocabulary that is easy to supervise.
      </li>
      <li>
        <span class="method-steps__n">03</span>
        <b>Align</b>
        Align the direction answer and the predicted action with the ground truth. The result is
        a plugin for existing autoregressive VLAs, with no extra data or interaction with other
        large models.
      </li>
    </ol>
  </section>
</template>

<style scoped>
.method__prose {
  margin-top: 1.6rem;
}

.method-steps {
  display: grid;
  grid-template-columns: repeat(3, minmax(0, 1fr));
  gap: clamp(1.2rem, 2.4vw, 2rem);
  margin: 2.2rem 0 0;
  padding: 0;
  list-style: none;
}

.method-steps li {
  padding-top: 0.7rem;
  border-top: 1px solid var(--line-strong);
  color: var(--ink-soft);
  font-size: 0.9rem;
  line-height: 1.55;
}

.method-steps__n {
  display: block;
  margin-bottom: 0.35rem;
  color: var(--accent);
  font-family: var(--ff-mono);
  font-size: 0.68rem;
  letter-spacing: 0.08em;
}

.method-steps b {
  display: block;
  margin-bottom: 0.2rem;
  color: var(--ink);
  font-size: 0.95rem;
  font-weight: 600;
}

@media (max-width: 760px) {
  .method-steps {
    grid-template-columns: minmax(0, 1fr);
    gap: 1rem;
  }
}
</style>
