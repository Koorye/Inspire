pip install huggingface_hub

mkdir pretrained/
cd pretrained/

current_dir=$(pwd)
cd ~/.cache/huggingface/hub
huggingface_cache_dir=$(pwd)
cd $current_dir

huggingface-cli download Stanford-ILIAD/prism-qwen25-extra-dinosiglip-224px-0_5b
if [ ! -d "prism-qwen25-extra-dinosiglip-224px-0_5b" ]; then
    ln -s ${huggingface_cache_dir}/models--Stanford-ILIAD--prism-qwen25-extra-dinosiglip-224px-0_5b/snapshots/5cfd2cc6da00c06e0be7abf35d43ec792d8e9498 ${current_dir}/prism-qwen25-extra-dinosiglip-224px-0_5b
fi

cd ..

mkdir runs
cd runs/

current_dir=$(pwd)
cd ~/.cache/huggingface/hub
huggingface_cache_dir=$(pwd)
cd $current_dir

huggingface-cli download koorye/minivla-libero-90
if [ ! -d "minivla-libero-90" ]; then
    ln -s ${huggingface_cache_dir}/models--koorye--minivla-libero-90/snapshots/7f1d9c4d90a3e2edd0075c8e3075acdd60890f6b ${current_dir}/minivla-libero-90
fi

huggingface-cli download koorye/minivla-inspire-libero-90
if [ ! -d "minivla-inspire-libero-90" ]; then
    ln -s ${huggingface_cache_dir}/models--koorye--minivla-inspire-libero-90/snapshots/f3704e8aed8db61763709288844e42b5b204eb99 ${current_dir}/minivla-inspire-libero-90
fi

cd ..

mkdir pretrained/
cd pretrained/

current_dir=$(pwd)
cd ~/.cache/huggingface/hub
huggingface_cache_dir=$(pwd)
cd $current_dir

huggingface-cli download Stanford-ILIAD/prism-qwen25-extra-dinosiglip-224px-0_5b
if [ ! -d "prism-qwen25-extra-dinosiglip-224px-0_5b" ]; then
    ln -s ${huggingface_cache_dir}/models--Stanford-ILIAD--prism-qwen25-extra-dinosiglip-224px-0_5b/snapshots/5cfd2cc6da00c06e0be7abf35d43ec792d8e9498 ${current_dir}/prism-qwen25-extra-dinosiglip-224px-0_5b
fi

cd ..

current_dir=$(pwd)
cd ~/.cache/huggingface/hub
huggingface_cache_dir=$(pwd)
cd $current_dir

huggingface-cli download Stanford-ILIAD/pretrain_vq
if [ ! -d "vq" ]; then
    ln -s ${huggingface_cache_dir}/models--Stanford-ILIAD--pretrain_vq/snapshots/30ef2227f97dde1abb6d522ea80af85384235008 ${current_dir}/vq
fi