Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798715105;
	b=pzmFZejnWTRjY7IYdIc7SxFuY5SruMQ3rIbPM/eotsTArZOVgkXjZXFOLwQ6MEIRKlRN
	 2hOAas55rsFLQyrLRSX3n/FhnaRmrf0vQUHgetYH0SmGfRkga6ZOurOoIBn47QzDEuJiw
	 21A5YgklP23BVqQMybI+hcUGdQuY9ADVHFGQQwAMRNU4VL8VpMb9l/PK2P/6LuXQzjbib
	 lPU2NxQqWgi7a3YaZELoIIh+CV1E3ej5ZXNAv8eoEtCCRcMtcK2aGo/ZpaGz9vZVJbPrO
	 byM2vxl03i3Lfw79rgTkGzIH77RVKRuTLXBTMbfZDJYxtuas+X1KQOusxP+Lv2+pvhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798715105;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Date;
	bh=Cou8KvnD9EY9MbnrUYN4EzGW22L12R3ftcj9N+XjYWE=;
	b=qwktjjNhkGl3xQRykQM36FUjhHpXvj63mfgSF8NpYSenc0+ZtYw/NZDqNCZpdzMvbr+H
	 MbcH41f42UyYy3k8lJ1HQ3tjrl+nsp9bzdI31H+e6RJ4Jxmtyv4598zT5IYf0g+3T9Apo
	 HG13ceL38FHM+5emoWj63yvagPjnTplzAQCWwDk1sMoPNzVVF+QfLLapnTfFkF6OIwqEO
	 3+DSHtKJ+QPtyxmWKVkqofez2sEutsFdpCr1ZKeNlCO2f+Z3lAIklzYPANopc25kf1B+p
	 95HsYfI60vF1scaJWM3SQvB5OM0kNWY0vzUyEZkvBNlFKNC/yST4fptpIxdruS7qgHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=grZaxsze;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 9A8E4606A31F
	for <syzbot@lists.linux.dev>; Thu, 31 Dec 2026 11:05:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=grZaxsze
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 256EF1F000DA;
	Thu, 31 Dec 2026 11:05:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798715105;
	bh=Cou8KvnD9EY9MbnrUYN4EzGW22L12R3ftcj9N+XjYWE=;
	h=From:To:Cc:Subject:Date;
	b=grZaxszekiyA810G8fNDs0CAd8BwSw47LR/B+z2JCJLdsUCJ6bT+RYA5ZpHA+fN/p
	 0UxzJhDEmTHlZRbfug9yuniwy0Jw3V3OF2C5xMv4HOT126+y7cAIHLFkhMZpgedWuK
	 t1czWQj0r4YN3g+EyAY4jvKXZpHObOir7hnY4QAsEZTuXcbIX+sO+LY7YEDco0HjQX
	 JcEiZrzzxzsG7PczBWOdYIa1fKL3ktixAl/UYR3vvNYy1JwjFpefBiarZqTTZ8za0e
	 jCwiE+29KHe+liQ02Rxg1kAFDPgyGlGFNko87faPx/sMlLX/Vst5TwLZD8JNu4rc5w
	 g7ELhhng2766Q==
From: "syzbot" <syzbot@kernel.org>
To: syzkaller-upstream-moderation@googlegroups.com
Cc: syzbot@lists.linux.dev
Subject: [PATCH RFC] media: vivid: align height to vdownsampling in remaining paths
Message-ID: <fd25d0f0-8af9-4b07-9f79-1b692c43c5d4@mail.kernel.org>
X-Mailing-List: syzbot@lists.linux.dev
List-Id: <syzbot.lists.linux.dev>
List-Post: <mailto:syzbot@lists.linux.dev>
List-Help: <mailto:syzbot+help@lists.linux.dev>
List-Subscribe: <mailto:syzbot+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:syzbot+unsubscribe@lists.linux.dev>
List-Owner: <mailto:syzbot+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Date: Thu, 31 Dec 2026 11:05:05 +0000 (UTC)

vivid_try_fmt_vid_cap() already rounds the capture height down to a
multiple of the format's maximum vertical subsampling factor because buffer
sizing in vid_cap_queue_setup() and vid_cap_buf_prepare() truncates height
/ vdownsampling[p] whereas tpg_fill_plane_buffer() writes
DIV_ROUND_UP(compose.height, 2) chroma lines for vertically subsampled
formats. However, vivid_vid_cap_s_selection() and vivid_update_format_cap()
can still introduce odd heights while a 4:2:0 format is active. For
example, setting V4L2_SEL_TGT_CROP with scaling enabled computes
min_rect.height = s->r.height / MAX_ZOOM, which can be odd, and updates
dev->fmt_cap_rect and tpg->buf_height without aligning to vdownsampling.
Similarly, non-scaling selection updates and vivid_update_format_cap() on
interlaced timings with height % 4 == 2 can halve the height to an odd
value, and tpg_reset_source() sets tpg->buf_height and tpg->compose.height
to that unaligned height. The resulting mismatch between the allocated
buffer size and the lines written by the test pattern generator causes a
vmalloc-out-of-bounds write:

BUG: KASAN: vmalloc-out-of-bounds in tpg_fill_plane_buffer
Write of size 1280 by task vivid-000-vid-c/5995
 tpg_fill_plane_buffer
 vivid_fillbuff
 vivid_thread_vid_cap_tick
 vivid_thread_vid_cap

Add a vivid_format_vdiv() helper in vivid-vid-common.h to compute the
maximum vdownsampling factor across a format's planes, reuse it in
vivid_try_fmt_vid_cap(), and enforce height alignment in the remaining
capture and output paths. In vivid_update_format_cap(), round
dev->compose_cap.height down to vivid_format_vdiv(dev->fmt_cap) after the
field-height division and before assigning dev->fmt_cap_rect, then call
tpg_s_buf_height() and tpg_s_crop_compose() to keep TPG's internal
buf_height and compose height synchronized. In vivid_vid_cap_s_selection(),
align heights to vdiv before vb2_is_busy() checks and state updates: for
V4L2_SEL_TGT_CROP with has_scaler_cap, round min_rect.height up and
max_rect.height down to vdiv so scaling limits such as MAX_ZOOM are
preserved rather than dropping below the minimum height; in the other crop
and compose branches, round s->r.height down to vdiv (or factor * vdiv
before dividing back by factor). Apply the symmetric alignment in
vivid_update_format_out(), vivid_try_fmt_vid_out(), and
vivid_vid_out_s_selection(), since output buffer sizing in
vid_out_queue_setup() and vid_out_buf_prepare() performs the same
truncating division by vdownsampling.

Formats without vertical subsampling have vivid_format_vdiv() equal to 1
and are unaffected. Performing the rounding before the vb2_is_busy() checks
ensures that busy queues still reject size changes after alignment.

Fixes: b521c375519f ("[media] vivid: add the new planar and monochrome formats")
Assisted-by: Gemini:gemini-helium Gemini:gemini-4-carbon Gemini:gemini-3.8-flash syzbot
Reported-by: syzbot+08f031b18bc914fa1990@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=08f031b18bc914fa1990
Link: https://syzkaller.appspot.com/ai_job?id=d7979ac9-9c2a-4345-ad7b-24726bd909e4
To: "Hans Verkuil" <hverkuil@kernel.org>
To: <linux-media@vger.kernel.org>
To: "Mauro Carvalho Chehab" <mchehab@kernel.org>
To: "Hans Verkuil" <hans.verkuil@cisco.com>

---
diff --git a/drivers/media/test-drivers/vivid/vivid-vid-cap.c b/drivers/media/test-drivers/vivid/vivid-vid-cap.c
index 147af0f9b..edf81e56b 100644
--- a/drivers/media/test-drivers/vivid/vivid-vid-cap.c
+++ b/drivers/media/test-drivers/vivid/vivid-vid-cap.c
@@ -456,7 +456,11 @@ void vivid_update_format_cap(struct vivid_dev *dev, bool keep_controls)
 	dev->compose_cap = dev->crop_cap;
 	if (V4L2_FIELD_HAS_T_OR_B(dev->field_cap))
 		dev->compose_cap.height /= 2;
+	dev->compose_cap.height = rounddown(dev->compose_cap.height,
+					    vivid_format_vdiv(dev->fmt_cap));
 	dev->fmt_cap_rect = dev->compose_cap;
+	tpg_s_buf_height(&dev->tpg, dev->fmt_cap_rect.height);
+	tpg_s_crop_compose(&dev->tpg, &dev->crop_cap, &dev->compose_cap);
 	tpg_s_video_aspect(&dev->tpg, vivid_get_video_aspect(dev));
 	tpg_s_pixel_aspect(&dev->tpg, vivid_get_pixel_aspect(dev));
 	tpg_update_mv_step(&dev->tpg);
@@ -570,7 +574,6 @@ int vivid_try_fmt_vid_cap(struct file *file, void *priv,
 	const struct vivid_fmt *fmt;
 	unsigned bytesperline, max_bpl;
 	unsigned factor = 1;
-	unsigned int vdiv = 1;
 	unsigned w, h;
 	unsigned p;
 	bool user_set_csc = !!(mp->flags & V4L2_PIX_FMT_FLAG_SET_CSC);
@@ -631,9 +634,7 @@ int vivid_try_fmt_vid_cap(struct file *file, void *priv,
 	 * so the generator writes one line past the end of the buffer.
 	 * Round the height down to keep both in sync.
 	 */
-	for (p = 0; p < fmt->planes; p++)
-		vdiv = max(vdiv, fmt->vdownsampling[p]);
-	mp->height = rounddown(mp->height, vdiv);
+	mp->height = rounddown(mp->height, vivid_format_vdiv(fmt));
 
 	/* This driver supports custom bytesperline values */
 
@@ -932,6 +933,7 @@ int vivid_vid_cap_s_selection(struct file *file, void *priv, struct v4l2_selecti
 	struct v4l2_rect *crop = &dev->crop_cap;
 	struct v4l2_rect *compose = &dev->compose_cap;
 	unsigned factor = V4L2_FIELD_HAS_T_OR_B(dev->field_cap) ? 2 : 1;
+	unsigned int vdiv = vivid_format_vdiv(dev->fmt_cap);
 	int ret;
 
 	if (!dev->has_crop_cap && !dev->has_compose_cap)
@@ -958,12 +960,12 @@ int vivid_vid_cap_s_selection(struct file *file, void *priv, struct v4l2_selecti
 			struct v4l2_rect max_rect = {
 				0, 0,
 				s->r.width * MAX_ZOOM,
-				s->r.height * MAX_ZOOM
+				rounddown(s->r.height * MAX_ZOOM, vdiv)
 			};
 			struct v4l2_rect min_rect = {
 				0, 0,
 				s->r.width / MAX_ZOOM,
-				s->r.height / MAX_ZOOM
+				roundup(s->r.height / MAX_ZOOM, vdiv)
 			};
 
 			v4l2_rect_set_min_size(&fmt, &min_rect);
@@ -982,6 +984,7 @@ int vivid_vid_cap_s_selection(struct file *file, void *priv, struct v4l2_selecti
 		} else if (dev->has_compose_cap) {
 			struct v4l2_rect fmt = dev->fmt_cap_rect;
 
+			s->r.height = rounddown(s->r.height, vdiv);
 			v4l2_rect_set_min_size(&fmt, &s->r);
 			if (!v4l2_rect_same_size(&dev->fmt_cap_rect, &fmt) &&
 			    vb2_is_busy(&dev->vb_vid_cap_q))
@@ -991,6 +994,7 @@ int vivid_vid_cap_s_selection(struct file *file, void *priv, struct v4l2_selecti
 			v4l2_rect_set_size_to(compose, &s->r);
 			v4l2_rect_map_inside(compose, &dev->fmt_cap_rect);
 		} else {
+			s->r.height = rounddown(s->r.height, vdiv);
 			if (!v4l2_rect_same_size(&s->r, &dev->fmt_cap_rect) &&
 			    vb2_is_busy(&dev->vb_vid_cap_q))
 				return -EBUSY;
@@ -1019,6 +1023,7 @@ int vivid_vid_cap_s_selection(struct file *file, void *priv, struct v4l2_selecti
 			};
 
 			v4l2_rect_set_max_size(&s->r, &max_rect);
+			s->r.height = rounddown(s->r.height, vdiv);
 			if (dev->has_crop_cap) {
 				struct v4l2_rect min_rect = {
 					0, 0,
@@ -1039,6 +1044,7 @@ int vivid_vid_cap_s_selection(struct file *file, void *priv, struct v4l2_selecti
 			s->r.top *= factor;
 			s->r.height *= factor;
 			v4l2_rect_set_max_size(&s->r, &dev->src_rect);
+			s->r.height = rounddown(s->r.height, factor * vdiv);
 			v4l2_rect_set_size_to(crop, &s->r);
 			v4l2_rect_map_inside(crop, &dev->crop_bounds_cap);
 			s->r.top /= factor;
@@ -1046,6 +1052,7 @@ int vivid_vid_cap_s_selection(struct file *file, void *priv, struct v4l2_selecti
 		} else {
 			v4l2_rect_set_size_to(&s->r, &dev->src_rect);
 			s->r.height /= factor;
+			s->r.height = rounddown(s->r.height, vdiv);
 		}
 		v4l2_rect_map_inside(&s->r, &dev->fmt_cap_rect);
 		*compose = s->r;
diff --git a/drivers/media/test-drivers/vivid/vivid-vid-common.h b/drivers/media/test-drivers/vivid/vivid-vid-common.h
index fb5878174..3aa720449 100644
--- a/drivers/media/test-drivers/vivid/vivid-vid-common.h
+++ b/drivers/media/test-drivers/vivid/vivid-vid-common.h
@@ -8,6 +8,8 @@
 #ifndef _VIVID_VID_COMMON_H_
 #define _VIVID_VID_COMMON_H_
 
+#include <linux/minmax.h>
+
 typedef int (*fmtfunc)(struct file *file, void *priv, struct v4l2_format *f);
 
 /*
@@ -22,6 +24,16 @@ extern const struct v4l2_dv_timings_cap vivid_dv_timings_cap;
 
 const struct vivid_fmt *vivid_get_format(struct vivid_dev *dev, u32 pixelformat);
 
+static inline unsigned int vivid_format_vdiv(const struct vivid_fmt *fmt)
+{
+	unsigned int vdiv = 1;
+	unsigned int p;
+
+	for (p = 0; p < fmt->planes; p++)
+		vdiv = max(vdiv, fmt->vdownsampling[p]);
+	return vdiv;
+}
+
 struct vivid_dev *vivid_input_is_connected_to(struct vivid_dev *dev);
 struct vivid_dev *vivid_output_is_connected_to(struct vivid_dev *dev);
 bool vivid_vid_can_loop(struct vivid_dev *dev);
diff --git a/drivers/media/test-drivers/vivid/vivid-vid-out.c b/drivers/media/test-drivers/vivid/vivid-vid-out.c
index 23e1d5a18..17f501a2f 100644
--- a/drivers/media/test-drivers/vivid/vivid-vid-out.c
+++ b/drivers/media/test-drivers/vivid/vivid-vid-out.c
@@ -272,6 +272,8 @@ void vivid_update_format_out(struct vivid_dev *dev)
 	dev->crop_out = dev->compose_out;
 	if (V4L2_FIELD_HAS_T_OR_B(dev->field_out))
 		dev->crop_out.height /= 2;
+	dev->crop_out.height = rounddown(dev->crop_out.height,
+					 vivid_format_vdiv(dev->fmt_out));
 	dev->fmt_out_rect = dev->crop_out;
 	for (p = 0; p < dev->fmt_out->planes; p++)
 		dev->bytesperline_out[p] =
@@ -398,6 +400,8 @@ int vivid_try_fmt_vid_out(struct file *file, void *priv,
 		mp->height = r.height / factor;
 	}
 
+	mp->height = rounddown(mp->height, vivid_format_vdiv(fmt));
+
 	/* This driver supports custom bytesperline values */
 
 	mp->num_planes = fmt->buffers;
@@ -684,6 +688,7 @@ int vivid_vid_out_s_selection(struct file *file, void *priv, struct v4l2_selecti
 	struct v4l2_rect *crop = &dev->crop_out;
 	struct v4l2_rect *compose = &dev->compose_out;
 	unsigned factor = V4L2_FIELD_HAS_T_OR_B(dev->field_out) ? 2 : 1;
+	unsigned int vdiv = vivid_format_vdiv(dev->fmt_out);
 	int ret;
 
 	if (!dev->has_crop_out && !dev->has_compose_out)
@@ -708,6 +713,7 @@ int vivid_vid_out_s_selection(struct file *file, void *priv, struct v4l2_selecti
 			};
 
 			v4l2_rect_set_max_size(&s->r, &max_rect);
+			s->r.height = rounddown(s->r.height, vdiv);
 			if (dev->has_compose_out) {
 				struct v4l2_rect min_rect = {
 					0, 0,
@@ -728,6 +734,7 @@ int vivid_vid_out_s_selection(struct file *file, void *priv, struct v4l2_selecti
 			s->r.top *= factor;
 			s->r.height *= factor;
 			v4l2_rect_set_max_size(&s->r, &dev->sink_rect);
+			s->r.height = rounddown(s->r.height, factor * vdiv);
 			v4l2_rect_set_size_to(compose, &s->r);
 			v4l2_rect_map_inside(compose, &dev->compose_bounds_out);
 			s->r.top /= factor;
@@ -735,6 +742,7 @@ int vivid_vid_out_s_selection(struct file *file, void *priv, struct v4l2_selecti
 		} else {
 			v4l2_rect_set_size_to(&s->r, &dev->sink_rect);
 			s->r.height /= factor;
+			s->r.height = rounddown(s->r.height, vdiv);
 		}
 		v4l2_rect_map_inside(&s->r, &dev->fmt_out_rect);
 		*crop = s->r;
@@ -755,12 +763,12 @@ int vivid_vid_out_s_selection(struct file *file, void *priv, struct v4l2_selecti
 			struct v4l2_rect max_rect = {
 				0, 0,
 				s->r.width * MAX_ZOOM,
-				s->r.height * MAX_ZOOM
+				rounddown(s->r.height * MAX_ZOOM, vdiv)
 			};
 			struct v4l2_rect min_rect = {
 				0, 0,
 				s->r.width / MAX_ZOOM,
-				s->r.height / MAX_ZOOM
+				roundup(s->r.height / MAX_ZOOM, vdiv)
 			};
 
 			v4l2_rect_set_min_size(&fmt, &min_rect);
@@ -777,6 +785,7 @@ int vivid_vid_out_s_selection(struct file *file, void *priv, struct v4l2_selecti
 		} else if (dev->has_crop_out) {
 			struct v4l2_rect fmt = dev->fmt_out_rect;
 
+			s->r.height = rounddown(s->r.height, vdiv);
 			v4l2_rect_set_min_size(&fmt, &s->r);
 			if (!v4l2_rect_same_size(&dev->fmt_out_rect, &fmt) &&
 			    vb2_is_busy(&dev->vb_vid_out_q))
@@ -785,6 +794,7 @@ int vivid_vid_out_s_selection(struct file *file, void *priv, struct v4l2_selecti
 			v4l2_rect_set_size_to(crop, &s->r);
 			v4l2_rect_map_inside(crop, &dev->fmt_out_rect);
 		} else {
+			s->r.height = rounddown(s->r.height, vdiv);
 			if (!v4l2_rect_same_size(&s->r, &dev->fmt_out_rect) &&
 			    vb2_is_busy(&dev->vb_vid_out_q))
 				return -EBUSY;


base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
-- 
This is an AI-generated patch subject to moderation.
Reply with '#syz upstream' to Sign-off the patch as a human author
and send it to the upstream kernel mailing lists.
Reply with '#syz reject' to reject it ('#syz unreject' to undo).
Reply with '#syz hold' to stop reporting the bug further ('#syz unhold' to undo).

See https://goo.gle/syzbot-ai-patches for information about AI-generated patches.
You can comment on the patch as usual, syzbot will try to address
the comments and send a new version of the patch if necessary.
syzbot engineers can be reached at syzkaller@googlegroups.com.
