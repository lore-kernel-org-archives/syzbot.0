Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798272165;
	b=faPlBWOPAy3+oGzIuSTWFJK/ly18mEhHEU8jFxqXOlp82B03XYw4AlcPDjcVQbrBAv4b
	 GKcwCVb1mlJSCW9Ac+7t6vp+otsbJjD0PyYp489BkSajFBi97FZcOPGEZi1dxFZnjA2lL
	 tiWRqIF4ec3UYmLncPg6BXPGTODgaLVB/9850ZBfbEsyMAkkCalQU/q6ivr6IGorkzF4b
	 /pR723HflBzsykEZ9Lo3+sXv0knby3yrT8SkM/BKws70EB9bMu3K3y5fdYtGzCMaYVadK
	 dGXwEnkXW/4i11TEbQM7xdfJL49lNk34yCMsKnJVLmLZbRkFUy/Z0RIo7LgoI2reOLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798272165;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Date;
	bh=O3iahdjcWGONY/bEcpn4mYQjS3e3gw0QzQu0PeGQCB4=;
	b=J2a0NUlTFEekD6r78YE2t+6aPxH+JQ2vqewBLVa2LxAXGxqIjBng1Y2lZuU1Km6n0b7x
	 1daSkLO8yc3m1js4cvJjF541fXlESo9XZ5CIGnzVrHsyVNWlp9hgx5EZDC3p+dcwk8YtQ
	 b7s/sfO9EXIw6GrmlC4EKzyBwYMB9EDxjuJ0E8I7B04YnFf78oJVtnuXGAYe63ywzKzcv
	 aKV9rEkJW8Oa6lzIwc8rtmQPkhkHnsKZ4I05g3aC+22mawkWQ0G1QGrfDGc3/pRbayDu8
	 RCw74INUpQU5UFdnhlhOgFHOqL14fIE77GVBRdrw5KqHtQ3HZctVTnidmhfMg2ifMzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J+wH7Qpd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 33EBC60A6F64
	for <syzbot@lists.linux.dev>; Sat, 26 Dec 2026 08:02:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J+wH7Qpd
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id E2F531F0154F;
	Sat, 26 Dec 2026 08:02:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798272165;
	bh=O3iahdjcWGONY/bEcpn4mYQjS3e3gw0QzQu0PeGQCB4=;
	h=From:To:Cc:Subject:Date;
	b=J+wH7QpdpNDaLwq8deVsCBOEqeBjC33qlnksNQxDV3AnzebqoRJEE7qoc6Jra3uoX
	 RpvUdSeGeQ3XVPWI4iaPoDx+jEI7cMYz2O21p2hwUF3jv/XK84RXdF5gWQAQpgnYGk
	 1dRI4GR3CMhNW65V41Fr+WIUFG96Hjjej7t4/v4pNXLjfanKAwYmE8OqSwizTj5JYa
	 aXxBqqzVglJsbHHJqgp6TRkntfh/iECa/6wtBLDgNpcJRyUbXUeMg1aHWQ9WGh8Xe5
	 FZ8eHXtGWHUDSYjGVOkKOXylkt7vE8B4FTKHy5mJFZuCDtZJFn2vstL8D7iAf4/mw/
	 4Srf6eS14z38g==
From: "syzbot" <syzbot@kernel.org>
To: syzkaller-upstream-moderation@googlegroups.com
Cc: syzbot@lists.linux.dev
Subject: [PATCH RFC] media: vivid: update bytesperline and align height on selection
Message-ID: <09b7d271-132f-4267-9d44-f9ef3ff91155@mail.kernel.org>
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
Date: Sat, 26 Dec 2026 08:02:44 +0000 (UTC)

In vivid_vid_cap_s_selection(), handling V4L2_SEL_TGT_CROP when the capture
queue is not busy can enlarge dev->fmt_cap_rect.width and
dev->compose_cap.width across all three branches (has_scaler_cap,
has_compose_cap, and the fallback branch) without updating
dev->tpg.bytesperline[]. The subsequent call to tpg_s_crop_compose()
propagates the wider compose rectangle to tpg, while vid_cap_queue_setup()
allocates buffers using the smaller stale stride returned by
tpg_g_line_width(). During streaming, tpg_fill_plane_buffer() writes the
wider rows using that stale stride, triggering a vmalloc out-of-bounds
write (and subsequent page fault) in tpg_fill_plane_pattern().

In addition, vivid_vid_cap_s_selection() and vivid_update_format_cap() can
store a height in dev->fmt_cap_rect.height and dev->tpg.buf_height that is
not aligned to the format's vertical subsampling factor (vdiv), bypassing
the alignment enforced by vivid_try_fmt_vid_cap(). Dividing an even frame
height by 2 for V4L2_FIELD_HAS_T_OR_B fields, or by MAX_ZOOM when scaling,
can produce an odd height for vertically subsampled formats where buffer
allocation truncates the chroma plane size while tpg_fill_plane_buffer()
writes an extra chroma line. The video output path has the same missing
stride update in vivid_vid_out_s_selection() under V4L2_SEL_TGT_COMPOSE and
lacks vdiv height alignment in vivid_update_format_out(),
vivid_try_fmt_vid_out(), and vivid_vid_out_s_selection().

Add a vivid_vid_vdiv() helper and extend vivid_vid_adjust_sel() to accept a
height alignment parameter h_align instead of hardcoding 2-pixel alignment,
preserving the existing V4L2_SEL_FLAG_LE and V4L2_SEL_FLAG_GE checks. In
vivid_vid_cap_s_selection(), align crop heights to max(2, vdiv * factor),
align compose heights to max(2, vdiv), round min_rect.height up to vdiv in
the has_scaler_cap branch, consolidate tpg_s_buf_height() after the crop
branches, and raise each buffer's stride via tpg_s_bytesperline() if it is
smaller than the minimum required for the updated dev->fmt_cap_rect.width.
Using tpg_s_bytesperline() keeps derived plane strides consistent for
single-buffer multi-plane formats, and only raising strides when too small
preserves larger custom bytesperline values set via VIDIOC_S_FMT.

Apply the corresponding changes to vivid_update_format_cap() (including
updating tpg_s_buf_height() and tpg_s_crop_compose()),
vivid_update_format_out(), vivid_try_fmt_vid_out(), and
vivid_vid_out_s_selection(). In vivid_vid_out_s_selection(), also map crop
inside fmt in the has_scaler_out branch, raise dev->bytesperline_out[] to
at least the minimum stride for buffer planes, and recompute derived plane
strides from plane 0 to match vivid_s_fmt_vid_out().

Fixes: ef834f7836ec ("[media] vivid: add the video capture and output parts")
Assisted-by: Gemini:gemini-helium Gemini:gemini-4-carbon Gemini:gemini-3.8-flash syzbot
Reported-by: syzbot+6cbbbd985b3b50bdb55e@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=6cbbbd985b3b50bdb55e
Link: https://syzkaller.appspot.com/ai_job?id=686a4464-63df-4b72-b46a-8ff440342bca
To: "Hans Verkuil" <hverkuil@kernel.org>
To: <linux-media@vger.kernel.org>
To: "Mauro Carvalho Chehab" <mchehab@kernel.org>
To: "Hans Verkuil" <hans.verkuil@cisco.com>

---
diff --git a/drivers/media/test-drivers/vivid/vivid-vid-cap.c b/drivers/media/test-drivers/vivid/vivid-vid-cap.c
index 147af0f9b..4d26e61c8 100644
--- a/drivers/media/test-drivers/vivid/vivid-vid-cap.c
+++ b/drivers/media/test-drivers/vivid/vivid-vid-cap.c
@@ -454,9 +454,20 @@ void vivid_update_format_cap(struct vivid_dev *dev, bool keep_controls)
 	dev->crop_cap = dev->src_rect;
 	dev->crop_bounds_cap = dev->src_rect;
 	dev->compose_cap = dev->crop_cap;
-	if (V4L2_FIELD_HAS_T_OR_B(dev->field_cap))
-		dev->compose_cap.height /= 2;
+	if (V4L2_FIELD_HAS_T_OR_B(dev->field_cap)) {
+		dev->compose_cap.height =
+			rounddown(dev->compose_cap.height / 2,
+				  vivid_vid_vdiv(dev->fmt_cap));
+		dev->crop_cap.height = dev->compose_cap.height * 2;
+	} else {
+		dev->compose_cap.height =
+			rounddown(dev->compose_cap.height,
+				  vivid_vid_vdiv(dev->fmt_cap));
+		dev->crop_cap.height = dev->compose_cap.height;
+	}
 	dev->fmt_cap_rect = dev->compose_cap;
+	tpg_s_buf_height(&dev->tpg, dev->fmt_cap_rect.height);
+	tpg_s_crop_compose(&dev->tpg, &dev->crop_cap, &dev->compose_cap);
 	tpg_s_video_aspect(&dev->tpg, vivid_get_video_aspect(dev));
 	tpg_s_pixel_aspect(&dev->tpg, vivid_get_pixel_aspect(dev));
 	tpg_update_mv_step(&dev->tpg);
@@ -570,7 +581,6 @@ int vivid_try_fmt_vid_cap(struct file *file, void *priv,
 	const struct vivid_fmt *fmt;
 	unsigned bytesperline, max_bpl;
 	unsigned factor = 1;
-	unsigned int vdiv = 1;
 	unsigned w, h;
 	unsigned p;
 	bool user_set_csc = !!(mp->flags & V4L2_PIX_FMT_FLAG_SET_CSC);
@@ -631,9 +641,7 @@ int vivid_try_fmt_vid_cap(struct file *file, void *priv,
 	 * so the generator writes one line past the end of the buffer.
 	 * Round the height down to keep both in sync.
 	 */
-	for (p = 0; p < fmt->planes; p++)
-		vdiv = max(vdiv, fmt->vdownsampling[p]);
-	mp->height = rounddown(mp->height, vdiv);
+	mp->height = rounddown(mp->height, vivid_vid_vdiv(fmt));
 
 	/* This driver supports custom bytesperline values */
 
@@ -932,6 +940,8 @@ int vivid_vid_cap_s_selection(struct file *file, void *priv, struct v4l2_selecti
 	struct v4l2_rect *crop = &dev->crop_cap;
 	struct v4l2_rect *compose = &dev->compose_cap;
 	unsigned factor = V4L2_FIELD_HAS_T_OR_B(dev->field_cap) ? 2 : 1;
+	unsigned int vdiv = vivid_vid_vdiv(dev->fmt_cap);
+	unsigned int h_align, p;
 	int ret;
 
 	if (!dev->has_crop_cap && !dev->has_compose_cap)
@@ -945,11 +955,13 @@ int vivid_vid_cap_s_selection(struct file *file, void *priv, struct v4l2_selecti
 	case V4L2_SEL_TGT_CROP:
 		if (!dev->has_crop_cap)
 			return -EINVAL;
-		ret = vivid_vid_adjust_sel(s->flags, &s->r);
+		h_align = max(2U, vdiv * factor);
+		ret = vivid_vid_adjust_sel(s->flags, &s->r, h_align);
 		if (ret)
 			return ret;
 		v4l2_rect_set_min_size(&s->r, &vivid_min_rect);
 		v4l2_rect_set_max_size(&s->r, &dev->src_rect);
+		s->r.height = rounddown(s->r.height, h_align);
 		v4l2_rect_map_inside(&s->r, &dev->crop_bounds_cap);
 		s->r.top /= factor;
 		s->r.height /= factor;
@@ -963,7 +975,7 @@ int vivid_vid_cap_s_selection(struct file *file, void *priv, struct v4l2_selecti
 			struct v4l2_rect min_rect = {
 				0, 0,
 				s->r.width / MAX_ZOOM,
-				s->r.height / MAX_ZOOM
+				roundup(s->r.height / MAX_ZOOM, vdiv)
 			};
 
 			v4l2_rect_set_min_size(&fmt, &min_rect);
@@ -978,7 +990,6 @@ int vivid_vid_cap_s_selection(struct file *file, void *priv, struct v4l2_selecti
 			}
 			v4l2_rect_map_inside(compose, &fmt);
 			dev->fmt_cap_rect = fmt;
-			tpg_s_buf_height(&dev->tpg, fmt.height);
 		} else if (dev->has_compose_cap) {
 			struct v4l2_rect fmt = dev->fmt_cap_rect;
 
@@ -987,7 +998,6 @@ int vivid_vid_cap_s_selection(struct file *file, void *priv, struct v4l2_selecti
 			    vb2_is_busy(&dev->vb_vid_cap_q))
 				return -EBUSY;
 			dev->fmt_cap_rect = fmt;
-			tpg_s_buf_height(&dev->tpg, fmt.height);
 			v4l2_rect_set_size_to(compose, &s->r);
 			v4l2_rect_map_inside(compose, &dev->fmt_cap_rect);
 		} else {
@@ -997,7 +1007,15 @@ int vivid_vid_cap_s_selection(struct file *file, void *priv, struct v4l2_selecti
 			v4l2_rect_set_size_to(&dev->fmt_cap_rect, &s->r);
 			v4l2_rect_set_size_to(compose, &s->r);
 			v4l2_rect_map_inside(compose, &dev->fmt_cap_rect);
-			tpg_s_buf_height(&dev->tpg, dev->fmt_cap_rect.height);
+		}
+		tpg_s_buf_height(&dev->tpg, dev->fmt_cap_rect.height);
+		for (p = 0; p < tpg_g_buffers(&dev->tpg); p++) {
+			unsigned int min_bpl =
+				(dev->fmt_cap_rect.width *
+				 dev->fmt_cap->bit_depth[p]) >> 3;
+
+			if (tpg_g_bytesperline(&dev->tpg, p) < min_bpl)
+				tpg_s_bytesperline(&dev->tpg, p, min_bpl);
 		}
 		s->r.top *= factor;
 		s->r.height *= factor;
@@ -1006,7 +1024,7 @@ int vivid_vid_cap_s_selection(struct file *file, void *priv, struct v4l2_selecti
 	case V4L2_SEL_TGT_COMPOSE:
 		if (!dev->has_compose_cap)
 			return -EINVAL;
-		ret = vivid_vid_adjust_sel(s->flags, &s->r);
+		ret = vivid_vid_adjust_sel(s->flags, &s->r, max(2U, vdiv));
 		if (ret)
 			return ret;
 		v4l2_rect_set_min_size(&s->r, &vivid_min_rect);
diff --git a/drivers/media/test-drivers/vivid/vivid-vid-common.c b/drivers/media/test-drivers/vivid/vivid-vid-common.c
index 786a1aa3b..8b61a7c5c 100644
--- a/drivers/media/test-drivers/vivid/vivid-vid-common.c
+++ b/drivers/media/test-drivers/vivid/vivid-vid-common.c
@@ -915,7 +915,8 @@ int fmt_sp2mp_func(struct file *file, void *priv,
 	return ret;
 }
 
-int vivid_vid_adjust_sel(unsigned flags, struct v4l2_rect *r)
+int vivid_vid_adjust_sel(unsigned int flags, struct v4l2_rect *r,
+			 unsigned int h_align)
 {
 	unsigned w = r->width;
 	unsigned h = r->height;
@@ -925,11 +926,11 @@ int vivid_vid_adjust_sel(unsigned flags, struct v4l2_rect *r)
 	h &= 0xffff;
 	if (!(flags & V4L2_SEL_FLAG_LE)) {
 		w++;
-		h++;
+		h += h_align - 1;
 		if (w < 2)
 			w = 2;
-		if (h < 2)
-			h = 2;
+		if (h < h_align)
+			h = h_align;
 	}
 	if (!(flags & V4L2_SEL_FLAG_GE)) {
 		if (w > MAX_WIDTH)
@@ -938,8 +939,8 @@ int vivid_vid_adjust_sel(unsigned flags, struct v4l2_rect *r)
 			h = MAX_HEIGHT;
 	}
 	w = w & ~1;
-	h = h & ~1;
-	if (w < 2 || h < 2)
+	h = rounddown(h, h_align);
+	if (w < 2 || h < h_align)
 		return -ERANGE;
 	if (w > MAX_WIDTH || h > MAX_HEIGHT)
 		return -ERANGE;
diff --git a/drivers/media/test-drivers/vivid/vivid-vid-common.h b/drivers/media/test-drivers/vivid/vivid-vid-common.h
index fb5878174..d7b4c1b05 100644
--- a/drivers/media/test-drivers/vivid/vivid-vid-common.h
+++ b/drivers/media/test-drivers/vivid/vivid-vid-common.h
@@ -28,7 +28,17 @@ bool vivid_vid_can_loop(struct vivid_dev *dev);
 void vivid_send_source_change(struct vivid_dev *dev, unsigned int type);
 void vivid_send_input_source_change(struct vivid_dev *dev, unsigned int input_index);
 
-int vivid_vid_adjust_sel(unsigned flags, struct v4l2_rect *r);
+static inline unsigned int vivid_vid_vdiv(const struct vivid_fmt *fmt)
+{
+	unsigned int vdiv = 1, p;
+
+	for (p = 0; p < fmt->planes; p++)
+		vdiv = max(vdiv, fmt->vdownsampling[p]);
+	return vdiv;
+}
+
+int vivid_vid_adjust_sel(unsigned int flags, struct v4l2_rect *r,
+			 unsigned int h_align);
 
 int vivid_enum_fmt_vid(struct file *file, void  *priv, struct v4l2_fmtdesc *f);
 int vidioc_g_std(struct file *file, void *priv, v4l2_std_id *id);
diff --git a/drivers/media/test-drivers/vivid/vivid-vid-out.c b/drivers/media/test-drivers/vivid/vivid-vid-out.c
index 23e1d5a18..fd0f8b308 100644
--- a/drivers/media/test-drivers/vivid/vivid-vid-out.c
+++ b/drivers/media/test-drivers/vivid/vivid-vid-out.c
@@ -270,8 +270,17 @@ void vivid_update_format_out(struct vivid_dev *dev)
 	dev->compose_out = dev->sink_rect;
 	dev->compose_bounds_out = dev->sink_rect;
 	dev->crop_out = dev->compose_out;
-	if (V4L2_FIELD_HAS_T_OR_B(dev->field_out))
-		dev->crop_out.height /= 2;
+	if (V4L2_FIELD_HAS_T_OR_B(dev->field_out)) {
+		dev->crop_out.height =
+			rounddown(dev->crop_out.height / 2,
+				  vivid_vid_vdiv(dev->fmt_out));
+		dev->compose_out.height = dev->crop_out.height * 2;
+	} else {
+		dev->crop_out.height =
+			rounddown(dev->crop_out.height,
+				  vivid_vid_vdiv(dev->fmt_out));
+		dev->compose_out.height = dev->crop_out.height;
+	}
 	dev->fmt_out_rect = dev->crop_out;
 	for (p = 0; p < dev->fmt_out->planes; p++)
 		dev->bytesperline_out[p] =
@@ -398,6 +407,8 @@ int vivid_try_fmt_vid_out(struct file *file, void *priv,
 		mp->height = r.height / factor;
 	}
 
+	mp->height = rounddown(mp->height, vivid_vid_vdiv(fmt));
+
 	/* This driver supports custom bytesperline values */
 
 	mp->num_planes = fmt->buffers;
@@ -684,6 +695,8 @@ int vivid_vid_out_s_selection(struct file *file, void *priv, struct v4l2_selecti
 	struct v4l2_rect *crop = &dev->crop_out;
 	struct v4l2_rect *compose = &dev->compose_out;
 	unsigned factor = V4L2_FIELD_HAS_T_OR_B(dev->field_out) ? 2 : 1;
+	unsigned int vdiv = vivid_vid_vdiv(dev->fmt_out);
+	unsigned int h_align, p;
 	int ret;
 
 	if (!dev->has_crop_out && !dev->has_compose_out)
@@ -695,7 +708,7 @@ int vivid_vid_out_s_selection(struct file *file, void *priv, struct v4l2_selecti
 	case V4L2_SEL_TGT_CROP:
 		if (!dev->has_crop_out)
 			return -EINVAL;
-		ret = vivid_vid_adjust_sel(s->flags, &s->r);
+		ret = vivid_vid_adjust_sel(s->flags, &s->r, max(2U, vdiv));
 		if (ret)
 			return ret;
 		v4l2_rect_set_min_size(&s->r, &vivid_min_rect);
@@ -742,11 +755,13 @@ int vivid_vid_out_s_selection(struct file *file, void *priv, struct v4l2_selecti
 	case V4L2_SEL_TGT_COMPOSE:
 		if (!dev->has_compose_out)
 			return -EINVAL;
-		ret = vivid_vid_adjust_sel(s->flags, &s->r);
+		h_align = max(2U, vdiv * factor);
+		ret = vivid_vid_adjust_sel(s->flags, &s->r, h_align);
 		if (ret)
 			return ret;
 		v4l2_rect_set_min_size(&s->r, &vivid_min_rect);
 		v4l2_rect_set_max_size(&s->r, &dev->sink_rect);
+		s->r.height = rounddown(s->r.height, h_align);
 		v4l2_rect_map_inside(&s->r, &dev->compose_bounds_out);
 		s->r.top /= factor;
 		s->r.height /= factor;
@@ -760,7 +775,7 @@ int vivid_vid_out_s_selection(struct file *file, void *priv, struct v4l2_selecti
 			struct v4l2_rect min_rect = {
 				0, 0,
 				s->r.width / MAX_ZOOM,
-				s->r.height / MAX_ZOOM
+				roundup(s->r.height / MAX_ZOOM, vdiv)
 			};
 
 			v4l2_rect_set_min_size(&fmt, &min_rect);
@@ -773,6 +788,7 @@ int vivid_vid_out_s_selection(struct file *file, void *priv, struct v4l2_selecti
 				v4l2_rect_set_min_size(crop, &min_rect);
 				v4l2_rect_set_max_size(crop, &max_rect);
 			}
+			v4l2_rect_map_inside(crop, &fmt);
 			dev->fmt_out_rect = fmt;
 		} else if (dev->has_crop_out) {
 			struct v4l2_rect fmt = dev->fmt_out_rect;
@@ -793,6 +809,19 @@ int vivid_vid_out_s_selection(struct file *file, void *priv, struct v4l2_selecti
 			crop->height /= factor;
 			v4l2_rect_map_inside(crop, &dev->fmt_out_rect);
 		}
+		for (p = 0; p < dev->fmt_out->buffers; p++) {
+			unsigned int min_bpl =
+				(dev->fmt_out_rect.width *
+				 dev->fmt_out->bit_depth[p]) >> 3;
+
+			if (dev->bytesperline_out[p] < min_bpl)
+				dev->bytesperline_out[p] = min_bpl;
+		}
+		for (p = dev->fmt_out->buffers; p < dev->fmt_out->planes; p++)
+			dev->bytesperline_out[p] =
+				(dev->bytesperline_out[0] *
+				 dev->fmt_out->bit_depth[p]) /
+				dev->fmt_out->bit_depth[0];
 		s->r.top *= factor;
 		s->r.height *= factor;
 		*compose = s->r;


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
