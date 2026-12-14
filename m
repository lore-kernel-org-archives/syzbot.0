Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797244408;
	b=Wfc9J1H4rOBA9ggLzRNKhevJyAVvUopOeNayet3rCvmpEnBE1UE6MyfdKtzJ/iS8698W
	 fNTlv7iTnTSIS87vKYXIptgbo0GKe4cTEga7n/cIwvzoWr+u/LQfV8zR461RVKQwvZVhe
	 zCh/1xRDnLgnLtxYaTJ98yFs5IxMUEmaziHYGKd2sPI26etFxizlntplmdpicyeA0T2jB
	 phnTEYtJB30DHPW1ZTTKj4Jb+5kdkgkyqkAU5gMELNfKBprcttPbcDBHGlrlx7XMWJMYF
	 N2iN8lpruDe7eo5cgVy8kcBYRw9zwdeh/ev8iBJM1swQjgCRfA4O0lydIo0ErrlZ0xg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797244408;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=4G8ZtDrMlK3WscGRln2Ao66FTcHVeEPz/8CRonXbLi0=;
	b=bN2nz490rVhpiZkzFUKLgJ2+3QEszAL+NovTnRgTdAzFCPWPS6N1XlE7LGIObz5ecsaz
	 mImEtVYQvsIdl42jYnIy7Nh1puICNcqkR4A27gt+RfuMWS5ME2Apd2IVwZfA0PxcVQIM6
	 mWwnzzTuk9pTkCXuiLTjjt1yDHCm9Oki1Dd8R46//j2kX2CyR6LrRI6LLzEV7fsMJFnKc
	 gktvewFz3jHbWBKxsA1EXal3pBjpQ8eZikYWVWvm+Gm1cyn3nUTZf64f1d2dSnfnR6Vzn
	 +09BsRydhuyFi0kyd0Mn7DLza1XclrkIlaRzoiSvFgWjCickuLNzblwX6+kqtNJX+yQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=exNE+e9v;
	arc=none smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84512606A31D
	for <syzbot@lists.linux.dev>; Mon, 14 Dec 2026 10:33:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84512606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=exNE+e9v
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c55ceef2408so440754366b.3
        for <syzbot@lists.linux.dev>; Mon, 14 Dec 2026 02:33:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797244406; x=1797849206; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4G8ZtDrMlK3WscGRln2Ao66FTcHVeEPz/8CRonXbLi0=;
        b=exNE+e9v0fhVqeCyS8y5brEIwizQ9B3efXynqdfKmH/YGFHcEOkiO/qmlMZYUP+UbA
         cgXdv6DN6hYAFqfRayAJS+4HPWQ0tWmHZCgrM5/jF6uVArvZXXxk0qlwdLRKU/kvBQnt
         QNrUegYnAZJmqzD3hkG+um6d0MLUa+ZLJ3htAfX3h4CCVTbPBSf0xA+Pqi2TUYM1xjF1
         IH+PE7eiHGuFaA5xm9KJfQOZCWMDWA94SIgS/HlZpgM0s/zoTKnT686GTo8eLy59SoG+
         CEYVQ6+AptYRT5u5EuQM/sEIwgvGV6ri3KzJ7MSYBk5UcmIO6+OGgMZE2E82AMuGvlkB
         EwNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797244406; x=1797849206;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4G8ZtDrMlK3WscGRln2Ao66FTcHVeEPz/8CRonXbLi0=;
        b=u9C06ry03W1bSsSYNDh3B3m8UFA7Gw24J9AVWvEtER8YembZSPx3mrdwcGIl3nI4H7
         Ttp6gV+OC2czAbkTwo5qdvSC+/QbW9MFqs9BOEGDDKM8igRRjSXM4uFTTKN9gaMDduIO
         7hhL5yOAxQtNpdJIh7E03UrMS+r95KvUK22tfWl7ZmQgEVViCRIBIakc1sBUTqwLyNNQ
         4vPy6pGR3dlUOEYw7py5iRJrKS3Qd6WMs3XZWvWpWmd4HYCP7O0H9GmAIvCdRbFMp5XD
         GNRoCBMYcCu4WJ8qflQ9g0Oy7b24Qy3iDrDYfVwnY4hNf0gV3SPlTm2yt0gM86USnemU
         ETBQ==
X-Gm-Message-State: APuU4Z/Y5dodJPKvxDCfoExVeA05lJTMCI3SWwB1/WCXxsVdFDkJF6xq
	+z92iVvl0tQqtJmdLYxWkcVy7lPo+UvhKY30pkSIKWH/2oAEA4KpNEh2
X-Gm-Gg: AZFdTZcGLqS0+w3Z8sFfZwKZYAzBNR/1Jlk3ynxeCmxCx9iWfj72cResEHni8eAGkHt
	q2wOdCS2oul8CnLyKtF8nAzUJTG5YTiPvbbZ1wx3I9RwV/q5mhTMhwiodg+tioOJ6mtwoRVoj4E
	V7ANMGpS/+q3/9WK2lQuuPf3odCrSsT7n28gkTBcCFz94v3JYKnAkL01r++wkG03xQ0luryQPaT
	WQrEIAcG71rFXXGG2NVWaii69l2pt527c0B4z3PxHyhx2eiWvmMFo046yz/awxYnxP9uaO4GK47
	iM6QazOGPwkDTCK+BCom+Y83ZNCiN5LTirRQ8WjiEPAAQPakHI+ICK45gRq1G8Oa8TKH6ck3Awb
	xQZmJKbNP4sHCl24j+3CQ7OqeXGP14su2hAGXoXsBKXzFZkHlWiEftahHfLUiTKdjVLoc+fdVoK
	xVdei9B0bjFpGn1mr3k07cK97r1gYepqLWoCGphhD2+tP81wN6/YF151f1/3L/IwJsGZOfl+Vqr
	0YzzFGIhXPOGLsjY3lzDV1g9EVgdsz9KTPuBYoTOK3FVsE41mLFl2xAetXbw9DYgbL/RMFzbSLx
	kL1lDdnvNsNVJLtFtofqQ7UUPkBQaOFZUXXdh4fvCFmrnIkU1dg0U4ZpzKEsnlNQaxqp4JKmHqj
	Ap34eRuTKxdmGrLfzTn8FvzYmpeTWTrd8EDrO0xOEgpEKyB5wx97/FUrwphf5o9ku9YM9wU7hYi
	h9D2Ct6HzG55qJFFlQS6RdY72TwvPsyRiycA6zNb2ACx9iU6GnGJ0wEJfKa8AqbN8=
X-Received: by 2002:a17:907:7b86:b0:c50:5005:8ecf with SMTP id a640c23a62f3a-c55f3a7b647mr353981766b.8.1797244405730;
        Mon, 14 Dec 2026 02:33:25 -0800 (PST)
Received: from [192.168.100.100] (87-205-15-91.static.ip.netia.com.pl. [87.205.15.91])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c560168125csm160000366b.3.2026.12.14.02.33.25
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 02:33:25 -0800 (PST)
Message-ID: <3155d49a-3bd0-4116-9158-d92b2d9e8086@gmail.com>
Date: Mon, 14 Dec 2026 11:33:24 +0100
X-Mailing-List: syzbot@lists.linux.dev
List-Id: <syzbot.lists.linux.dev>
List-Post: <mailto:syzbot@lists.linux.dev>
List-Help: <mailto:syzbot+help@lists.linux.dev>
List-Subscribe: <mailto:syzbot+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:syzbot+unsubscribe@lists.linux.dev>
List-Owner: <mailto:syzbot+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RFC] drm/atomic: Fix use-after-free in
 drm_atomic_helper_wait_for_vblanks()
To: syzbot <syzbot@kernel.org>, syzkaller-upstream-moderation@googlegroups.com
Cc: syzbot@lists.linux.dev
References: <6bf3549e-f500-4bc6-ada0-656182b4ca47@mail.kernel.org>
Content-Language: en-US
From: Krystian Kaniewski <krystianmkaniewski@gmail.com>
In-Reply-To: <6bf3549e-f500-4bc6-ada0-656182b4ca47@mail.kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/3/26 19:33, syzbot wrote:
> In the atomic commit pipeline, drm_atomic_helper_wait_for_vblanks() is
> called after drm_atomic_helper_commit_hw_done() has signaled completion of
> the hardware commit. Once drm_atomic_helper_swap_state() installs
> new_crtc_state into crtc->state and hw_done is signaled, the commit no
> longer owns new_crtc_state. A subsequent commit only waits on hw_done and
> flip_done before swapping out and freeing the previous crtc->state via
> drm_atomic_commit_default_clear(). If a nonblocking commit's commit_work
> worker is preempted between drm_atomic_helper_commit_hw_done() and
> drm_atomic_helper_wait_for_vblanks(), a concurrent synchronous commit can
> free new_crtc_state, causing a slab-use-after-free read when
> drm_atomic_helper_wait_for_vblanks() checks new_crtc_state->active.
> 
> Add a bool active field to struct __drm_crtcs_state, reset it in
> drm_atomic_commit_default_clear(), and cache new_crtc_state->active into
> state->crtcs[i].active during drm_atomic_helper_swap_state() before hw_done
> can be signaled. Update drm_atomic_helper_wait_for_vblanks() to iterate
> with for_each_old_crtc_in_state() and check state->crtcs[i].active instead
> of dereferencing new_crtc_state. This keeps the flag within the lifetime of
> struct drm_atomic_commit without delaying hw_done until after vblank waits.
> 
> Fixes: 9f2a7950e77a ("drm/atomic-helper: nonblocking commit support")
> Assisted-by: Gemini:gemini-4-hydrogen Gemini:gemini-4-carbon Gemini:gemini-3.8-flash syzbot
> Reported-by: syzbot+0f999d26a4fd79c3a23b@syzkaller.appspotmail.com
> Closes: https://syzkaller.appspot.com/bug?extid=0f999d26a4fd79c3a23b
> Link: https://syzkaller.appspot.com/ai_job?id=a0c63f30-6a0c-4071-bd8a-8aeba5423908
> To: "David Airlie" <airlied@gmail.com>
> To: <dri-devel@lists.freedesktop.org>
> To: "Maarten Lankhorst" <maarten.lankhorst@linux.intel.com>
> To: "Maxime Ripard" <mripard@kernel.org>
> To: "Simona Vetter" <simona@ffwll.ch>
> To: "Thomas Zimmermann" <tzimmermann@suse.de>
> To: "Daniel Vetter" <daniel.vetter@ffwll.ch>
> 
> ---
> diff --git a/drivers/gpu/drm/drm_atomic.c b/drivers/gpu/drm/drm_atomic.c
> index 9bb761eda..25414f803 100644
> --- a/drivers/gpu/drm/drm_atomic.c
> +++ b/drivers/gpu/drm/drm_atomic.c
> @@ -318,6 +318,7 @@ void drm_atomic_commit_default_clear(struct drm_atomic_commit *state)
>  		state->crtcs[i].state_to_destroy = NULL;
>  		state->crtcs[i].old_state = NULL;
>  		state->crtcs[i].new_state = NULL;
> +		state->crtcs[i].active = false;
>  
>  		if (state->crtcs[i].commit) {
>  			drm_crtc_commit_put(state->crtcs[i].commit);
> diff --git a/drivers/gpu/drm/drm_atomic_helper.c b/drivers/gpu/drm/drm_atomic_helper.c
> index ccfe3840d..24c50f89b 100644
> --- a/drivers/gpu/drm/drm_atomic_helper.c
> +++ b/drivers/gpu/drm/drm_atomic_helper.c
> @@ -1890,7 +1890,7 @@ drm_atomic_helper_wait_for_vblanks(struct drm_device *dev,
>  				   struct drm_atomic_commit *state)
>  {
>  	struct drm_crtc *crtc;
> -	struct drm_crtc_state *old_crtc_state, *new_crtc_state;
> +	struct drm_crtc_state *old_crtc_state;
>  	int i, ret;
>  	unsigned int crtc_mask = 0;
>  
> @@ -1901,8 +1901,8 @@ drm_atomic_helper_wait_for_vblanks(struct drm_device *dev,
>  	if (state->legacy_cursor_update)
>  		return;
>  
> -	for_each_oldnew_crtc_in_state(state, crtc, old_crtc_state, new_crtc_state, i) {
> -		if (!new_crtc_state->active)
> +	for_each_old_crtc_in_state(state, crtc, old_crtc_state, i) {
> +		if (!state->crtcs[i].active)
>  			continue;
>  
>  		ret = drm_crtc_vblank_get(crtc);
> @@ -3333,6 +3333,7 @@ int drm_atomic_helper_swap_state(struct drm_atomic_commit *state,
>  		new_crtc_state->state = NULL;
>  
>  		state->crtcs[i].state_to_destroy = old_crtc_state;
> +		state->crtcs[i].active = new_crtc_state->active;
>  		crtc->state = new_crtc_state;
>  
>  		if (new_crtc_state->commit) {
> diff --git a/include/drm/drm_atomic.h b/include/drm/drm_atomic.h
> index 3ae35b09c..5224e1a98 100644
> --- a/include/drm/drm_atomic.h
> +++ b/include/drm/drm_atomic.h
> @@ -231,6 +231,17 @@ struct __drm_crtcs_state {
>  
>  	s32 __user *out_fence_ptr;
>  	u64 last_vblank_count;
> +
> +	/**
> +	 * @active:
> +	 *
> +	 * Cached value of &drm_crtc_state.active from @new_state, saved in
> +	 * drm_atomic_helper_swap_state() for use by
> +	 * drm_atomic_helper_wait_for_vblanks() after
> +	 * drm_atomic_helper_commit_hw_done() is called, when @new_state may
> +	 * already have been freed by a concurrent commit.
> +	 */
> +	bool active;
>  };
>  
>  struct __drm_connnectors_state {
> 
> 
> base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
#syz upstream

-- 
Krystian Kaniewski
