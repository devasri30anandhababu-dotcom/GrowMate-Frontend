-- ============================================================================
-- GrowMate - Demonstration Sample Data
-- IMPORTANT: All sample nurseries, reviews, and community entries are clearly
-- marked as demonstration data (is_demo_data = TRUE) and do not represent real
-- verified businesses or customer accounts.
--
-- Admin account initialization is handled securely by AdminInitializer.java
-- using environment variables (GROWMATE_ADMIN_EMAIL / GROWMATE_ADMIN_PASSWORD).
-- No production password is stored in SQL or source code.
-- ============================================================================

USE growmate_db;

-- DETAILED 10-STEP GROWING GUIDES (rich editorial instructions for key plants)
INSERT INTO growing_guides
(plant_id, title, before_planting, seed_sapling_prep, soil_preparation, planting_procedure, watering_instructions, sunlight_instructions, fertilizer_instructions, growth_stages_summary, pest_prevention, harvesting_maintenance, status, is_expert_verified)
VALUES
(1, 'Complete Balcony & Bed Guide to Heirloom Roma Tomatoes',
 'Choose a south- or west-facing site receiving 6–8 hours of unobstructed light. Assemble a sturdy 120 cm cage or stake before planting so roots remain undisturbed later.',
 'Select plump, dark-green saplings 15–20 cm tall without yellowing bottom leaves. If starting from seed, soak for 4 hours in lukewarm water and germinate indoors at 22–26°C.',
 'Blend 40% screened garden loam, 35% mature compost or vermicompost, 15% coco peat, and 10% perlite. Mix in a small handful of crushed eggshell or rock phosphate for calcium.',
 'Pinch off the lowest pair of leaves and bury two-thirds of the stem vertically—new stabilizing roots will emerge along the buried stem. Firm soil gently and water deeply.',
 'Water slowly at soil level each morning in peak heat so roots grow deep. Keep foliage dry and add 3 cm of dry straw or leaf mulch to steady soil moisture.',
 'Provide at least 6 hours of direct sun. In intense summer afternoons above 35°C, filter light with a 30% shade cloth to prevent blossom drop.',
 'Apply balanced organic fertilizer at transplanting. Once first yellow flowers open, switch to biweekly potassium- and calcium-rich tomato feed or banana-peel compost tea.',
 'Germination (7–10 days) → Seedling (3–4 wks) → Vegetative Climb (4–6 wks) → Flowering & Fruit Set (6–8 wks) → Ripening Harvest (10–12 wks).',
 'Inspect leaf undersides weekly for aphids and whiteflies. Spray diluted cold-pressed neem oil (5 ml/L with mild soap) at dusk if pests appear, and prune bottom leaves touching soil.',
 'Pick fruit once uniformly crimson with a light give. Cleanly remove yellowing lower branches to preserve airflow; clear spent vines at season end and refresh soil with compost.',
 'APPROVED', TRUE),

(10, 'Architectural Care Guide for Monstera Deliciosa',
 'Pick a warm spot near a bright window filtered by sheer linen curtains. Check room airflow and keep clear of harsh AC vents or radiators.',
 'If starting from a cutting, verify at least one prominent leaf node and aerial root bump. Root in clean filtered water for 3–5 weeks until roots exceed 5 cm.',
 'Combine 40% coarse orchid bark, 25% coco coir, 20% perlite or pumice, and 15% worm castings so oxygen reaches roots easily.',
 'Set the plant slightly in front of a damp coir moss pole. Tie the main woody stem loosely with soft jute twine—never bind individual leaf petioles.',
 'Wait until the top 5 cm feels dry to the touch, then pour room-temperature water until it runs freely out the drainage holes. Empty the saucer after 10 minutes.',
 'Bright indirect light encourages iconic split fenestrations. Avoid direct harsh noon sun which can scorch glossy leaf margins.',
 'Feed half-strength liquid organic houseplant fertilizer once monthly from spring through early autumn; pause during cool winter rest.',
 'Rooting / Establishment (3–6 wks) → Juvenile Heart Leaves (2–6 mos) → First Split Fenestrations (8–14 mos) → Mature Climbing Canopy (18+ mos).',
 'Wipe both sides of leaves monthly with a damp soft cloth to deter spider mites and thrips and boost light absorption.',
 'Prune damaged or overly long stems cleanly just above a node. Propagate pruned nodes in water to grow fuller plants or share cuttings.',
 'APPROVED', TRUE),

(7, 'Terracotta Cultivation Guide for English Lavender',
 'Select your sunniest dry balcony ledge or wall top. Unglazed terracotta pots are strongly preferred because porous clay releases excess water rapidly.',
 'Choose compact bushy nursery plugs with healthy silver-green tips and no dark woody base rot. Gently tease outer circling roots before potting.',
 'Blend 50% standard potting soil, 35% coarse horticultural sand or fine pumice, and 15% aged compost. Keep soil lean and slightly alkaline.',
 'Plant crown flush with soil line—never bury lower stems. Top-dress with fine white gravel to reflect light beneath foliage and prevent collar dampness.',
 'Water thoroughly only after the top half of the pot feels dry. Established lavender tolerates short dry spells far better than consistently damp roots.',
 'Give 6–8 hours of full direct sun daily for compact growth and peak floral fragrance.',
 'Skip heavy fertilizers, which promote floppy stems with fewer flowers. A light dusting of compost once each spring is sufficient.',
 'Establishment (4–6 wks) → Bud Formation (8–10 wks) → Peak Bloom (12–16 wks) → Post-Bloom Rest & Light Trim.',
 'Good drainage and airflow prevent virtually all issues. Remove any dead woody twigs promptly after heavy monsoon rains.',
 'Harvest flower spikes when bottom buds open; hang tied bundles upside down in a dark airy room. Trim plants back by one-third after blooming to maintain shape.',
 'APPROVED', TRUE),

(11, 'Consistent Indoor Care for Fiddle Leaf Fig',
 'Measure natural light levels and select the brightest draft-free corner. Once positioned, avoid moving the tree repeatedly across rooms.',
 'Inspect nursery specimens for crisp glossy dark-green leaves without dark brown soggy base edges. Acclimate undisturbed for two weeks before repotting.',
 'Mix 50% peat-free quality indoor potting soil, 30% medium pine bark, and 20% perlite for rapid aeration and reliable drainage.',
 'Move up just one pot size wider when roots visibly circle drainage holes. Keep the root flare level with the soil surface and brace gently if tall.',
 'Insert a finger 5–7 cm into the mix before watering. Soak thoroughly until drainage flows, then let the tray empty completely.',
 'Six hours of bright filtered east or south-facing light produces strong vertical stems and generous leaf canopies.',
 'Offer gentle balanced liquid feed every 4 weeks during warm growth months, flushing soil with plain water once each quarter.',
 'Acclimation (2–4 wks) → Active Leaf Flush (Spring–Summer) → Canopy Thickening (Annual) → Winter Dormancy Pause.',
 'Dust broad leaves regularly so stomata breathe and watch for fine webbing along leaf veins indicating spider mites.',
 'Pinch the very tip in spring only if you want branching. Rotate the pot one quarter-turn monthly for symmetrical upright growth.',
 'APPROVED', TRUE),

(16, 'Daily Courtyard Guide to Holy Basil (Tulsi)',
 'Place your planter where morning sunlight arrives directly for 4–6 hours, sheltered from harsh afternoon winds.',
 'Soak fresh seeds for 2 hours or take 12 cm softwood stem cuttings from mature healthy plants, stripping lower leaves.',
 'Combine equal parts garden soil, aged compost, and coco peat with a handful of river sand for airy root drainage.',
 'Scatter tiny seeds lightly onto moist soil without burying deeply, or set saplings flush with the rim in a 10–12 inch clay pot.',
 'Water gently each morning so soil feels softly damp but never muddy. Reduce frequency slightly in cool winter mornings.',
 'Strong morning sun keeps leaves fragrant, deeply colored, and dense with essential oils.',
 'Work two tablespoons of vermicompost into the topsoil monthly to sustain vigorous leaf flushes.',
 'Germination (7–12 days) → True Leaves (3 wks) → Bushy Branching (6–8 wks) → Continuous Leaf Harvest.',
 'Pinch away early dry seed spikes promptly so energy returns to foliage; apply mild neem spray if aphids cluster on tender tips.',
 'Harvest leafy tips regularly using clean fingernails or herb shears—frequent trimming encourages a rounded fragrant bush.',
 'APPROVED', TRUE),

(4, 'Container Growing Guide for Dwarf Meyer Lemon',
 'Choose the sunniest sheltered courtyard spot with room for a heavy terracotta container resting on breathable pot feet.',
 'Purchase a grafted dwarf Meyer lemon sapling to ensure reliable fruit quality and compact manageable height within two seasons.',
 'Blend 45% loamy soil, 30% aged pine bark or leaf mold, 15% coarse sand, and 10% rich compost for crisp drainage.',
 'Position the graft union (subtle bulge near lower trunk) clearly above the soil line. Water deeply to settle air pockets.',
 'Check 5 cm beneath the surface; soak deeply every 3–5 days in warm weather and never leave roots standing in trapped saucer water.',
 'Six to eight hours of direct sun powers abundant scented blossoms and full-flavored sweet fruit.',
 'Feed with an organic citrus fertilizer rich in iron and magnesium in early spring, midsummer, and autumn.',
 'Spring Blossom Flush → Green Fruit Set → Gradual Swelling (4–6 mos) → Golden Harvest Ripening (7–9 mos).',
 'Apply diluted neem oil at dusk on fresh pale-green leaf flushes to deter citrus leaf miners and scale.',
 'Clip ripe deep-yellow lemons with shears, leaving a tiny green stem cap. Prune only crossing dead branches after harvest.',
 'APPROVED', TRUE);

-- Add concise 10-step guides for remaining featured categories
INSERT INTO growing_guides
(plant_id, title, before_planting, seed_sapling_prep, soil_preparation, planting_procedure, watering_instructions, sunlight_instructions, fertilizer_instructions, growth_stages_summary, pest_prevention, harvesting_maintenance, status, is_expert_verified)
VALUES
(19, 'Window-Box Guide to Sweet Genovese Basil',
 'Pick a warm sunny kitchen sill or east-facing balcony railing box.',
 'Use fresh untreated seeds or root 10 cm cuttings in glass water for 7 days.',
 'Fill with light compost-enriched potting mix plus 15% perlite.',
 'Space plants 18 cm apart so air moves freely between stems.',
 'Water soil base every morning in summer without soaking leaves.',
 'Aim for 6 hours of warm daily sunlight.',
 'Feed weak organic liquid compost tea every 3 weeks.',
 'Sprout (5–7 days) → Leaf Pairs (3 wks) → Lush Bush (6 wks).',
 'Ensure spacing and morning watering to avoid downy mildew.',
 'Pinch just above leaf nodes and remove flower buds immediately.',
 'APPROVED', TRUE),
(13, 'Glasshouse & Terrace Guide for Container Olive Trees',
 'Pick the sunniest courtyard angle with steady air movement.',
 'Choose a healthy multi-year nursery sapling with straight trunk structure.',
 'Mix 50% loam, 30% fine grit or sand, and 20% compost.',
 'Set pot on clay feet over a 3 cm gravel drainage layer.',
 'Soak deeply every 5–7 days once upper soil feels distinctly dry.',
 'Requires 6–8 hours of bright unfiltered sunlight daily.',
 'Top-dress once each early spring with balanced slow-release feed.',
 'Spring New Shoots → Delicate Blossoms → Mature Silvery Canopy.',
 'Sunlight and open pruning prevent scale and peacock spot.',
 'Thin crossing inner shoots in late winter to keep an open airy frame.',
 'APPROVED', TRUE);

-- PLANT GROWTH STAGES (sample timeline milestones)
INSERT INTO plant_growth_stages (plant_id, stage_order, stage_name, duration_days, description, care_tip) VALUES
(1, 1, 'Germination',       '7–10 days',  'Warm moist seeds crack open and lift tiny pale cotyledon leaves.',          'Keep mix lightly damp at 24°C.'),
(1, 2, 'Seedling',          '14–28 days', 'True serrated tomato leaves unfold and stems thicken.',                    'Provide strong morning sun to prevent legginess.'),
(1, 3, 'Vegetative Climb',  '30–45 days', 'Main leader climbs rapidly and forms vigorous side shoots.',               'Tie loosely to stake and mulch base.'),
(1, 4, 'Flowering',         '45–65 days', 'Clusters of star-shaped yellow flowers open for pollination.',             'Tap stems gently midday to assist pollen release.'),
(1, 5, 'Fruit Ripening',    '70–85 days', 'Green plum fruits swell and gradually blush deep crimson.',                'Reduce heavy watering slightly for richer flavor.'),

(10, 1, 'Node Rooting',     '3–6 weeks',  'Stem cuttings push pale thick roots inside clean water or moss.',          'Refresh water weekly until roots reach 5 cm.'),
(10, 2, 'Juvenile Leaf',    '2–6 months', 'Solid heart-shaped glossy leaves emerge steadily.',                        'Position near bright filtered light.'),
(10, 3, 'First Splits',     '8–14 months','Iconic lateral fenestrations appear on newest large foliage.',             'Guide aerial roots toward damp coir pole.'),
(10, 4, 'Mature Canopy',    '18+ months', 'Broad double-fenestrated leaves anchor the room gracefully.',              'Wipe dust monthly with damp cloth.'),

(7, 1, 'Plug Rooting',      '4–6 weeks',  'Young plugs knit silver roots into gritty terracotta mix.',                'Water sparingly to build deep roots.'),
(7, 2, 'Foliage Mound',     '6–10 weeks', 'Compact fragrant mounds establish upright silver stems.',                  'Full direct sun prevents soft sprawl.'),
(7, 3, 'Full Bloom',        '12–16 weeks','Tall aromatic violet flower spikes rise above foliage.',                   'Cut stems when lower third of buds open.'),
(7, 4, 'Rest & Trim',       'Post-bloom', 'Light shaping maintains woody compact form for future years.',             'Trim by one-third above green leaf line.');
