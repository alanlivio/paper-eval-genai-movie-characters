---
marp: true
theme: default
paginate: true
---

# Emotion Fidelity Benchmark

### Societal Impact of AI-Generated Human Videos

**Alan Guedes** & **Dominic Lees**  
University of Reading  
Departments of Computer Science & Film, Theatre and Television  
Target Venue: *Digital Society* (Springer Nature)

---

# Background & Motivation

- **Paradigm Shifts in Digital Character Synthesis**:
  - Traditional MoCap + VFX (Gollum, Avatar): High fidelity driven directly by human performer kinematics.
  - Neural MoCap & Face Re-enactment: Hybrid blending of live performance with deep generative replacement.
  - Autonomous Generative AI Video (T2V & A2V): Synthesis directly from text prompts and speech audio without physical performers.
- **The Core Research Question**:
  - Can state-of-the-art Generative AI models perform emotion with the fidelity, subtlety, and somatic craft of a human actor?

---

# Evaluated Generative Architectures

- **Model A: Runway Gen-3 Alpha (Commercial Foundation)**:
  - Commercial multimodal video foundation model.
  - High aesthetic surface polish, cinematic lighting, and closed proprietary pipeline.
- **Model B: HunyuanVideo-Avatar (Tencent / Open-Source)**:
  - Audio-driven Latent Diffusion Transformer (A2V) synthesizing talking human avatars.
  - Fully auditable open-source weights and inspectable cross-modal latent layers.
- **Architectural Context (Non-Evaluated Prior Work)**:
  - Open-source Diffusion Transformers like Wan2.1 and Hunyuan-Video define current text-to-video baselines, but were not part of the empirical audio-driven focus group trials.

---

# Evaluation Methodology

- **Participant Focus Group Trial**:
  - Multidisciplinary evaluation panel comprising Film and Television academics, professional acting researchers, and student filmmakers.
  - Comparative A/B blind evaluation across four iconic cinema scenes:
    - **Anger**: Jack Nicholson in *A Few Good Men* (vocal projection, explosive rage).
    - **Encouragement**: Sylvester Stallone in *Rocky Balboa* (focused gaze, vocal warmth).
    - **Joy**: Robin Williams in *Dead Poets Society* (radiant warmth, spontaneous smile).
    - **Gratitude**: Robin Williams & Matt Damon in *Good Will Hunting* (vulnerable catharsis).
- **Evaluation Criteria**:
  - Expression Realism (ER), Emotional Intensity (EI), Temporal Coherence (TC), Aesthetic Quality (AQ).

---

# FACS Action Unit Analysis: Generative Deficits

- **Anger (AU4 / AU23 / AU24 Deficit)**:
  - Human actor knits corrugator supercilii (AU4) and tightens lips (AU23/24).
  - Models fail to recruit AU4; brow remains flat, creating a vacant "slack mask."
- **Joy (AU6 / AU12 Duchenne Smile Deficit)**:
  - Genuine smile requires zygomaticus major (AU12) AND orbicularis oculi (AU6).
  - Models execute isolated AU12 with flaccid AU6; missing crow's feet yields a plastic grimace.
- **Gratitude (AU1 / AU15 Deficit)**:
  - Somatic softening requires frontalis medialis (AU1) and lip corner depression (AU15).
  - Models maintain inert periocular regions, divorcing the face from vulnerable vocal delivery.
- **Encouragement (AU1 / AU2 Deficit)**:
  - Empathetic reassurance pairs AU1/AU2 brow elevation with steady, communicative eye contact.
  - Models display robotic, unblinking stares where mouth movement is decoupled from eye warmth.

---

# Cross-Modal Disconnect & Autonomic Deficits

- **The Viseme Illusion ("Dead Eyes")**:
  - Acoustic encoders (Wav2Vec/HuBERT) map audio spectrograms to vocal tract visemes (lips/jaw).
  - Avatar training losses optimize lip-sync, providing zero supervisory signal for upper facial thirds.
  - Lacking affective conditioning, upper face defaults to neutral prior mode: trembling voice paired with inert "dead eyes."
- **Involuntary Autonomic & Physiological Deficits**:
  - Pupillary Dynamics: Invariant pupils lacking emotional dilation (mydriasis) or constriction (miosis).
  - Vascular Perfusion: Static skin albedo without autonomic blushing or pallor under emotional arousal.
  - Neuromuscular Micro-Tremors: Linear latent interpolation eliminates high-frequency tremors (quivering chin/lip).
  - Tear Meniscus: Dry, glassy eyes lacking tear accumulation or moisture dynamics during emotional catharsis.
  - Respiratory Cadence: Head animates as a floating bust without chest expansion or breath catch.

---

# Discussion: Technical vs. Societal Dimensions

- **Technical Challenges**:
  - Integration of anatomical muscle constraints and FACS-guided loss functions.
  - High-resolution temporal coherence and latent deformation stabilization.
  - End-to-end multimodal alignment between vocal timbre and facial dynamics.
- **Societal & Ethical Dimensions**:
  - Performer consent, identity rights, and digital likeness protection (e.g., SAG-AFTRA 2023 strike).
  - Displacement of creative labor across voice acting, stunt work, and background performers.
  - Archival authenticity and provenance tracking in historical film restoration.

---

# International AI Regulatory Frameworks

- **European Union (EU AI Act - 2024/1689)**:
  - Article 50 mandatory machine-readable watermarking and disclosure of synthetic media.
  - Emotion recognition systems in workplaces and education classified as high-risk or prohibited.
- **United States (Copyright Office & Judicial Precedent)**:
  - USCO 2023 Guidance and *Thaler v. Perlmutter*: Strictly mandates human authorship for copyright.
  - Pure GenAI outputs are uncopyrightable; studios risk generating unprotected IP.
  - Performer protections rely on state Right of Publicity statutes and union bargaining.
- **Labor Regimes & Collective Bargaining (SAG-AFTRA 2023)**:
  - Codified "digital replicas" with mandatory informed consent and scale compensation.

---

# Project Dissemination & Artifacts

- **Springer Nature Publication Workflow**:
  - Full academic manuscript formatted in Springer Nature `sn-jnl` article layout for *Digital Society*.
  - Formal submission cover letter addressing the *Digital Society* editorial board.
- **Interactive Web Showcase (Zensical)**:
  - Complete video evaluation matrix across Anger, Encouragement, Gratefulness, and Joy.
  - Interactive playback speed controls, frame stepping, snapshot capture, and synchronized comparison.
  - Hosted at: `https://alanlivio.github.io/paper-eval-genai-movie-characters`

---

# Conclusion & Future Directions

- **Summary of Findings**:
  - While GenAI achieves photorealistic textures, emotional expressivity remains superficial and prone to emotional flattening.
  - Hybrid human-in-the-loop workflows remain essential for authentic artistic performance.
- **Next Roadmap Milestones**:
  - Quantitative micro-expression benchmarking using automated OpenFace/FACS tracking.
  - Incorporating actor feedback loops into diffusion latent guidance.
  - Formalizing policy frameworks for responsible AI deployment in film production.
