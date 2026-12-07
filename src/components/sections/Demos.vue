<script setup>
import SectionHead from '../SectionHead.vue'
import DemoGrid from '../DemoGrid.vue'

const realSeen = [
  {
    task: 'Cookies Towel',
    baseline: './videos/main/real/baseline/cookies_towel_thumb.mp4',
    ours: './videos/main/real/inspire/cookies_towel_thumb.mp4',
    wide: true,
  },
  {
    task: 'Left Bowl Middle',
    baseline: './videos/main/real/baseline/left_bowl_on_middle_bowl_thumb.mp4',
    ours: './videos/main/real/inspire/left_bowl_on_middle_bowl_thumb.mp4',
    wide: true,
  },
  {
    task: 'Blue Cup Plate',
    baseline: './videos/main/real/baseline/blue_cup_plate_thumb.mp4',
    ours: './videos/main/real/inspire/blue_cup_plate_thumb.mp4',
    wide: true,
  },
  {
    task: 'Pull Bottom Plate',
    baseline: './videos/main/real/baseline/pull_bottom_plate_thumb.mp4',
    ours: './videos/main/real/inspire/pull_bottom_plate_thumb.mp4',
    wide: true,
  },
]

const realUnseen = [
  {
    task: 'Pick Orange',
    baseline: './videos/main/real/baseline/pick_orange_thumb.mp4',
    ours: './videos/main/real/inspire/pick_orange_thumb.mp4',
    wide: true,
  },
  {
    task: 'Banana Towel',
    baseline: './videos/main/real/baseline/banana_towel_thumb.mp4',
    ours: './videos/main/real/inspire/banana_towel_thumb.mp4',
    wide: true,
  },
  {
    task: 'Ball Book',
    baseline: './videos/main/real/baseline/ball_book_thumb.mp4',
    ours: './videos/main/real/inspire/ball_book_thumb.mp4',
    wide: true,
  },
  {
    task: 'Orange Cup Plate',
    baseline: './videos/main/real/baseline/orange_cup_plate_thumb.mp4',
    ours: './videos/main/real/inspire/orange_cup_plate_thumb.mp4',
    wide: true,
  },
]

const liberoSeen = [
  {
    task: 'Butter Drawer',
    baseline: './videos/main/libero/baseline/90_butter_drawer.mp4',
    square: true,
    ours: './videos/main/libero/inspire/90_butter_drawer.mp4',
  },
  {
    task: 'Moka Stove',
    baseline: './videos/main/libero/baseline/90_moka_stove.mp4',
    square: true,
    ours: './videos/main/libero/inspire/90_moka_stove.mp4',
  },
  {
    task: 'Sauce Tray',
    baseline: './videos/main/libero/baseline/90_sauce_tray.mp4',
    square: true,
    ours: './videos/main/libero/inspire/90_sauce_tray.mp4',
  },
  {
    task: 'Book Caddy',
    baseline: './videos/main/libero/baseline/90_book_caddy.mp4',
    square: true,
    ours: './videos/main/libero/inspire/90_book_caddy.mp4',
  },
]

const liberoUnseen = [
  {
    task: 'Bowl Plate · Goal',
    baseline: './videos/main/libero/baseline/goal_bowl_plate.mp4',
    square: true,
    ours: './videos/main/libero/inspire/goal_bowl_plate.mp4',
  },
  {
    task: 'Cheese Basket · Object',
    baseline: './videos/main/libero/baseline/object_cheese_basket.mp4',
    square: true,
    ours: './videos/main/libero/inspire/object_cheese_basket.mp4',
  },
  {
    task: 'Bowl Plate · Spatial',
    baseline: './videos/main/libero/baseline/spatial_bowl_plate.mp4',
    square: true,
    ours: './videos/main/libero/inspire/spatial_bowl_plate.mp4',
  },
  {
    task: 'Book Caddy · 10',
    baseline: './videos/main/libero/baseline/10_book_caddy.mp4',
    square: true,
    ours: './videos/main/libero/inspire/10_book_caddy.mp4',
  },
]

const calvin = [
  {
    task: 'Sequence 7',
    baseline: './videos/main/calvin/seq7_success0.mp4',
    square: true,
    ours: './videos/main/calvin/seq7_success5.mp4',
  },
  {
    task: 'Sequence 179',
    baseline: './videos/main/calvin/seq179_success0.mp4',
    square: true,
    ours: './videos/main/calvin/seq179_success5.mp4',
  },
]
</script>

<template>
  <section id="demos" class="sec">
    <SectionHead
      index="01"
      kicker="Demonstrations"
      title="What InSpire changes on the robot"
      lede="Baseline and InSpire for the same scenario, paired. Clips play automatically when they come into view; click a clip to pause it."
    />

    <DemoGrid title="Real world" subtitle="seen tasks" meta="π₀-FAST backbone" ours-label="+ InSpire" :pairs="realSeen" />
    <DemoGrid title="Real world" subtitle="unseen factors" meta="π₀-FAST backbone" ours-label="+ InSpire" :pairs="realUnseen" />
    <DemoGrid
      title="LIBERO"
      subtitle="seen tasks"
      meta="miniVLA-VQ · LIBERO-90"
      ours-label="+ InSpire"
      :pairs="liberoSeen"
    />
    <DemoGrid
      title="LIBERO"
      subtitle="unseen tasks"
      meta="Goal · Object · Spatial · LIBERO-10"
      ours-label="+ InSpire"
      :pairs="liberoUnseen"
    />
    <DemoGrid title="CALVIN" subtitle="ABC→D sequences" meta="miniVLA-VQ" ours-label="+ InSpire" :pairs="calvin" />
  </section>
</template>
