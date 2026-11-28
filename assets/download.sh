#!/bin/zsh
# Downloads the Higgsfield-generated assets (round 1) into assets/generated/.
cd "$(dirname "$0")"
mkdir -p generated
B="https://d8j0ntlcm91z4.cloudfront.net/user_3J6b1u1ljFb9PHvsy0HR49r90eg"
get() { curl -sSf -o "generated/$1" "$B/$2" && echo "ok  $1"; }
get coin-gilded-blank.png      hf_20261128_203037_3d414828-9a88-4a7e-ba07-c4a8a5f98f7a.png
get coin-gilded-yes.png        hf_20261128_203037_4a7f218d-9fb4-4f23-b18f-62e55e45cf1b.png
get coin-pop-blank.png         hf_20261128_203338_22bb1d51-eef2-4bf1-bb9d-c54cc4272b65.png  # regenerated on white, then background removed
get coin-pop-blank-whitebg.png hf_20261128_203259_2e1aa1b3-92b6-4711-b379-6f59c8517b2c.png
get coin-oracle-sun.png        hf_20261128_203037_20a0b0f8-6675-4cb4-8fb1-4668785f49a3.png
get coin-oracle-blank.png      hf_20261128_203943_7735ed73-1c3a-428e-8dee-474789a0f8aa.png
get coin-oracle-moon.png      hf_20261128_203038_c280ebcd-e7c6-4e0e-979b-7e57fbefbe09.png
get coin-copper-blank.png      hf_20261128_203036_80430ca0-b518-4f3f-a8f7-22b786ef6785.png
get coin-porcelain-blank.png   hf_20261128_203036_a09e3ee1-9da7-4a72-881c-a71463d40da0.png
get coin-jade-blank.png        hf_20261128_203037_c2a1125f-91f9-4e83-8fdd-ba4910a390d8.png
get coin-pop-spinner.png       hf_20261128_203036_aa3a8644-f686-4322-83ff-8ac2e66483b5.png
get app-icon.png               hf_20261128_203036_82eb5746-299e-4fba-8ade-ea9b46c9e209.png
get bg-gilded-felt.png         hf_20261128_203036_750450e7-7244-4157-8ca3-2ea07dcaa5c7.png
get bg-oracle-sky.png          hf_20261128_203038_758cad7f-6f30-4a00-aad3-cdd2a9580b24.png
