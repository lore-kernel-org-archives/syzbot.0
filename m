Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797614914;
	b=Q8cx+1GFe59ANqBQyD3hZswiWiBQdjxtAkYcGMrp9gZpS5asLl+4dt0JphPp9b0uLj9z
	 3HJU1cG/I+GooCx9ZdwT4dEVhEZqL13NKbgDuGdvFRJgvGy8MLVKvfxJDojtDPdtJRFbz
	 /HyYQ8TrLt/us+RUYX/r3kcEUIPmaLFtXIi2zSrlFBSgFS1lo4Ig0cLDrjuRbUO+LIFf1
	 vsf7NDGYL30oDmCvusy3LpyBuFhMJ8dnjsfpIW+u/LEjUCoGcQrKvC4uHizzH21hCGgxo
	 MDakSHkO8l+BTY55P1TSbnuwZbr1HevGWc9AiWMiYMsCE8B2es4RDd6LZKJNDmtjO8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797614914;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=bvLGM7RvQ+qq5OqG8vWi+Lhqk3u7OZl6GSD5v96MQhw=;
	b=kRUv9zvvPrsI4KLV+Nu/E83g6dP42kr/HqMcEuDl7n15E8lAIX2J2I4O7yA+S2/4d50W
	 9BCv7cFsehLMzf7OdD1oP3fvss4fBUReB53Cf9uvUuhx4OIdZwPi0T6pOd9QNHvgClEpz
	 YGR3/EPkW6fXOHiVyk38qPxwDakfBAjakw5QSdE7Wj5dv7Vwu6P4ZFM+WFO+vmz6PWi+j
	 hllN8GRJzgdOMMQhaqzXTzT9mmDUw6JX92x6ql3+niJnby5/qqDjZulDcZ1GvMBqCNgmy
	 GBIjUbpvd5Zkb7Jy4MCPyLvf02LBz9TyNhXxXkivPe1jbikOggaoPfadlbUGmgyLcoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0mLFR0cS;
	arc=none smtp.remote-ip=209.85.208.45
Received: from mail-ed1-f45.google.com (mail-ed1-f45.google.com [209.85.208.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48AEB606A32D
	for <syzbot@lists.linux.dev>; Fri, 18 Dec 2026 17:28:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48AEB606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0mLFR0cS
Received: by mail-ed1-f45.google.com with SMTP id 4fb4d7f45d1cf-6bcbb79c939so2864503a12.2
        for <syzbot@lists.linux.dev>; Fri, 18 Dec 2026 09:28:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797614913; x=1798219713; darn=lists.linux.dev;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=bvLGM7RvQ+qq5OqG8vWi+Lhqk3u7OZl6GSD5v96MQhw=;
        b=0mLFR0cSQQY3jBmmmK2+0SPJve9spgQx4y3pt41fxj86ahrcvRbRv8y1kCXF6D/2EA
         tJeH4zzu4s2RtcNpbaZ8XqFKBMLIw7tmqCHjkgO6N4Z/g8xiR3blpvpM0f7GUHZEWaib
         nKK351RtQdMKqRSoLhxmxc8D415kpWI9T8rOlB+vsjsXzqQqscHtYnWVlV6JZ8b/PR9g
         eb00+wyTxBWH43zvf/6wQoWTFh1840thDbh8nlByba9AwTYfBrFwlH9h49Dad4MycMGA
         wdp9cfQpQmdI5v2a5pIV+oS+KuXRlRkQnAri3xf+IDEYtiVcXYTOT4VcHgdsdQ2vhhw0
         ftsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797614913; x=1798219713;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=bvLGM7RvQ+qq5OqG8vWi+Lhqk3u7OZl6GSD5v96MQhw=;
        b=Qa3Il9OFKPxwCGs8fAOHZ/skVb6w0MCQsPkSydzGpKW89SpenUvl3WFEk3lt16foii
         vQqLKTjQ/MD026ziqwJOhV5aseefZPxjonxOevqkXRrCxRqS4v2fFRfWGWNKz5SjwI5k
         QT7Fa4BUKZIvtEmQaeFu9FyZhzeYN76qPa+UgCi0c2VLZOdk3zS5I9az7ZmAZg7e8f2U
         cy+zfkDXJ8uOvWM36owclnCpHpukerwutTEhZiJVlv7YB318K57hBNhwhRj+/0QK2L7V
         hueSc+NyCV4FB1ttdACHS9LEAlrgpYDXQ4O787ANeR9opL0tKtPp9pLNokwIj6fIJY8a
         Sq7Q==
X-Forwarded-Encrypted: i=1; AL+hErG6spdvKY4UjRMcXuIjZf/YUZOk5QKRrJJjSm9/Sq8vWZsbv13NeK69KAGHs+2rhFWEQvSjWDQ=@lists.linux.dev
X-Gm-Message-State: AB4q+uHVLgyje08O7J1GhgWbJsk12Xjcx5Y5rfqtn6tuHYv48nHiMS7z
	Hg9n1ie0Td6p0wNEfyRlJp4djWvq8W1sCE1k9eAq+AHig6MuGcGHOnH9czotU0Dy
X-Gm-Gg: AZFdTZfaNNi1TM5zHBNx3gXxnAgc9SplyHZjQpqhIoRcajfh23cCJQzf/PJrq4Xy8hX
	soHsudZXvwU3Z37+S1jjc6ytgrVdoxkIuxf77HSbA9U65Vqfw6e7Fdgc3RPl3aIaa/bHqKQoLJe
	574EMgmLKv0u8OoAG7y40Txyi/kZJaJmTamwGbI9pWleEENzuVCqOxAAyPrA3BPk+Y0CKKUWcsH
	oSW9p0mlXWg2Hfv1QQCsG4KF3xkN03T1loZXAx8NOw7j06Ml9KSVYXGZowXjjjYvzDfO7mGILzK
	Oiz4zHzD+7Le8GboDcCMD9ET1FhxnYOTLcY7RGVcyKU7LitTrSmIzX7NOKghpH4Kbwa5uL2zxak
	HRxGZWRWTH7KBfDCGca1UulQt7Oua2bIhYWb/xyKECJhdbpk9Vq8KUJGJE6nPpGRF/mc9gtPD07
	XJuXhtdq0BdyJcR4MkRESXEiL8Kiog3YJvEPfEi4mfsa5YXKWs4yQ/o8HAJUHsCAKC6spupxugT
	3xQCPKnVHtQ/yWG1nnqVb5z/WTfB6k8pImVEeJKwhqVAOPd8nmltDBc3B7GP1ze38CrE4n/WU4E
	iOeUCD+YFsZvL9+kxt2+AAW0DnAkEBQChVSbjwdMZtw0jtEvqyehLBkZEzbMzL1J4b3OVyosMHi
	vYLYY
X-Received: by 2002:a05:6402:249f:b0:6ba:1f45:324b with SMTP id 4fb4d7f45d1cf-6cb350a74d6mr3868851a12.40.1797614912336;
        Fri, 18 Dec 2026 09:28:32 -0800 (PST)
Received: from localhost ([188.146.170.172])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6cafbe7825bsm2014039a12.26.2026.12.18.09.28.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 09:28:31 -0800 (PST)
Date: Fri, 18 Dec 2026 18:28:30 +0100
From: Bart Chronowski <immersa.bartosz.chronowski@gmail.com>
To: syzbot <syzbot@kernel.org>
Cc: syzkaller-upstream-moderation@googlegroups.com, syzbot@lists.linux.dev
Subject: Re: [PATCH RFC v3] drm/lease: Use kvmalloc and bound object_count in
 create lease ioctl
Message-ID: <ktlwnpswt5il7p7fioyfga7t4lkhw3rfu6asfln5w6ayvjzlbf@wfrldtdgltsp>
References: <35ebff09-f171-48d9-8f54-8184e1a9756b@mail.kernel.org>
X-Mailing-List: syzbot@lists.linux.dev
List-Id: <syzbot.lists.linux.dev>
List-Post: <mailto:syzbot@lists.linux.dev>
List-Help: <mailto:syzbot+help@lists.linux.dev>
List-Subscribe: <mailto:syzbot+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:syzbot+unsubscribe@lists.linux.dev>
List-Owner: <mailto:syzbot+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
In-Reply-To: <35ebff09-f171-48d9-8f54-8184e1a9756b@mail.kernel.org>

In drm_mode_create_lease_ioctl(), check cl->object_count against
  DRM_MAX_LEASE_OBJECTS once, after validating the flags and before
  drm_file_get_master(). Return -EINVAL above 1024. Drop the separate
  INT_MAX check since 1024 fits in an int. Use memdup_array_user() for
  the IDs and kzalloc_objs() for the zeroed pointer array. Free both
  with kfree().
 =20
Kind Regards,
BART CHRONOWSKI


On Fri, Nov 13, 2026 at 01:42:37PM +0000, syzbot wrote:
> In drm_mode_create_lease_ioctl(), user space supplies an object_count and
> an array of object_ids to be leased. The kernel copies the IDs from user
> space using memdup_array_user(), and then fill_object_idr() allocates a
> temporary array of pointers using kcalloc() (at
> drivers/gpu/drm/drm_lease.c:389 in the reported tree).
>=20
> Because kcalloc() performs a kmalloc-family allocation with GFP_KERNEL
> (which lacks __GFP_NOWARN), if user space requests a sufficiently large
> object_count (for example, 1,000,000 mode objects), the allocation for the
> pointer array (1,000,000 * 8 =3D 8,000,000 bytes on 64-bit systems) requi=
res
> order 11 pages. This exceeds MAX_PAGE_ORDER and triggers a warning in the
> page allocator (stack trace from a later source revision):
>=20
> WARNING: mm/page_alloc.c:5340 at alloc_order_allowed mm/page_alloc.c:5340
> [inline]
> WARNING: mm/page_alloc.c:5340 at __alloc_frozen_pages_noprof+0xe4/0x640
> mm/page_alloc.c:5397
> Call trace:
>  alloc_order_allowed mm/page_alloc.c:5340 [inline]
>  __alloc_frozen_pages_noprof+0xe4/0x640 mm/page_alloc.c:5397
>  alloc_pages_mpol+0x1fc/0x3d0 mm/mempolicy.c:2486
>  alloc_frozen_pages_noprof+0xe0/0x214 mm/mempolicy.c:2557
>  ___kmalloc_large_node+0xf0/0x160 mm/slub.c:5353
>  __kmalloc_large_node_noprof+0x2c/0x8c mm/slub.c:5385
>  fill_object_idr drivers/gpu/drm/drm_lease.c:389 [inline]
>  drm_mode_create_lease_ioctl+0x45c/0x15c8 drivers/gpu/drm/drm_lease.c:521
>  drm_ioctl_kernel+0x250/0x328 drivers/gpu/drm/drm_ioctl.c:817
>  drm_ioctl+0x65c/0xa58 drivers/gpu/drm/drm_ioctl.c:914
>  vfs_ioctl fs/ioctl.c:51 [inline]
>  __do_sys_ioctl fs/ioctl.c:597 [inline]
>=20
> Furthermore, cl->object_count is an unbounded __u32, whereas helper
> functions such as fill_object_idr() take object_count as a signed integer.
> A value of cl->object_count greater than INT_MAX is converted to a signed
> parameter (becoming negative) rather than causing signed arithmetic
> overflow. In addition, an allocation size exceeding INT_MAX would trigger=
 a
> WARN_ON_ONCE inside __kvmalloc_node_noprof().
>=20
> Fix these issues by validating cl->object_count early in
> drm_mode_create_lease_ioctl() so that values exceeding INT_MAX are reject=
ed
> with -EINVAL. In addition, cap object_count to DRM_MAX_LEASE_OBJECTS
> (1024). In DRM, only CRTCs, connectors, and planes are leaseable, and DRM
> core bounds each to 32 objects via 32-bit index bitmasks (totaling at most
> 96 leaseable objects). A limit of 1024 covers all supported leaseable
> objects while staying within a reasonable allocation budget. Additionally,
> switch the object_ids allocation to vmemdup_array_user() and the objects
> pointer array allocation to kvzalloc_objs(), freeing both with kvfree().
> The vmalloc fallback eliminates the high-order allocation warning, while
> the count limit controls resource usage.
>=20
> Fixes: 62884cd386b8 ("drm: Add four ioctls for managing drm mode object l=
eases [v7]")
> Assisted-by: Gemini:gemini-3.8-flash syzbot
> Reported-by: syzbot+6754751ad05524dae739@syzkaller.appspotmail.com
> Closes: https://syzkaller.appspot.com/bug?extid=3D6754751ad05524dae739
> Link: https://syzkaller.appspot.com/ai_job?id=3D0997bcbd-3b20-4d02-8e3b-6=
b65df7f4a0e
> To: "David Airlie" <airlied@gmail.com>
> To: <dri-devel@lists.freedesktop.org>
> To: "Maarten Lankhorst" <maarten.lankhorst@linux.intel.com>
> To: "Maxime Ripard" <mripard@kernel.org>
> To: "Simona Vetter" <simona@ffwll.ch>
> To: "Thomas Zimmermann" <tzimmermann@suse.de>
> To: "Keith Packard" <keithp@keithp.com>
> Cc: <linux-kernel@vger.kernel.org>
>=20
> ---
> v3:
> - Correct the description of the reported-tree allocation to kcalloc() in=
stead of kzalloc_objs().
> - Label the quoted warning stack trace as coming from a later source revi=
sion.
>=20
> v2:
> - Define DRM_MAX_LEASE_OBJECTS (1024) and cap object_count to it to bound=
 per-request resource usage based on supported leaseable DRM objects.
> - Validate cl->object_count > INT_MAX directly in early checks.
> - Update commit description to clarify conversion to signed parameter, al=
location budget rationale, and historical warning site line in reported tre=
e.
> https://lore.kernel.org/all/c18e659d-1e93-4309-8c28-d9fa96827675@mail.ker=
nel.org/T/
>=20
> v1:
> https://lore.kernel.org/all/4c497e30-fff3-4ef0-81f9-b9b47ca9e22f@mail.ker=
nel.org/T/
> ---
> diff --git a/drivers/gpu/drm/drm_lease.c b/drivers/gpu/drm/drm_lease.c
> index 5d2cf724c..6f05dde38 100644
> --- a/drivers/gpu/drm/drm_lease.c
> +++ b/drivers/gpu/drm/drm_lease.c
> @@ -3,6 +3,9 @@
>   * Copyright =C2=A9 2017 Keith Packard <keithp@keithp.com>
>   */
>  #include <linux/file.h>
> +#include <linux/limits.h>
> +#include <linux/slab.h>
> +#include <linux/string.h>
>  #include <linux/uaccess.h>
> =20
>  #include <drm/drm_auth.h>
> @@ -69,6 +72,14 @@
>  #define drm_for_each_lessee(lessee, lessor) \
>  	list_for_each_entry((lessee), &(lessor)->lessees, lessee_list)
> =20
> +/*
> + * Only CRTCs, connectors, and planes are leaseable, and DRM core bounds
> + * each to 32 objects (32-bit index bitmasks). Cap per-request object_co=
unt
> + * to a small finite limit that covers all supported leaseable objects
> + * within a reasonable allocation budget.
> + */
> +#define DRM_MAX_LEASE_OBJECTS 1024
> +
>  static uint64_t drm_lease_idr_object;
> =20
>  struct drm_master *drm_lease_owner(struct drm_master *master)
> @@ -386,7 +397,7 @@ static int fill_object_idr(struct drm_device *dev,
>  	int ret;
>  	bool universal_planes =3D READ_ONCE(lessor_priv->universal_planes);
> =20
> -	objects =3D kzalloc_objs(struct drm_mode_object *, object_count);
> +	objects =3D kvzalloc_objs(struct drm_mode_object *, object_count);
>  	if (!objects)
>  		return -ENOMEM;
> =20
> @@ -462,7 +473,7 @@ static int fill_object_idr(struct drm_device *dev,
>  		if (objects[o])
>  			drm_mode_object_put(objects[o]);
>  	}
> -	kfree(objects);
> +	kvfree(objects);
>  	return ret;
>  }
> =20
> @@ -496,6 +507,11 @@ int drm_mode_create_lease_ioctl(struct drm_device *d=
ev,
>  		return -EINVAL;
>  	}
> =20
> +	if (cl->object_count > INT_MAX) {
> +		drm_dbg_lease(dev, "too many objects: %u\n", cl->object_count);
> +		return -EINVAL;
> +	}
> +
>  	lessor =3D drm_file_get_master(lessor_priv);
>  	/* Do not allow sub-leases */
>  	if (lessor->lessor) {
> @@ -509,8 +525,15 @@ int drm_mode_create_lease_ioctl(struct drm_device *d=
ev,
>  	/* Handle leased objects, if any */
>  	idr_init(&leases);
>  	if (object_count !=3D 0) {
> -		object_ids =3D memdup_array_user(u64_to_user_ptr(cl->object_ids),
> -					       object_count, sizeof(__u32));
> +		if (object_count > DRM_MAX_LEASE_OBJECTS) {
> +			drm_dbg_lease(dev, "too many objects: %zu\n", object_count);
> +			ret =3D -EINVAL;
> +			idr_destroy(&leases);
> +			goto out_lessor;
> +		}
> +
> +		object_ids =3D vmemdup_array_user(u64_to_user_ptr(cl->object_ids),
> +						object_count, sizeof(__u32));
>  		if (IS_ERR(object_ids)) {
>  			ret =3D PTR_ERR(object_ids);
>  			idr_destroy(&leases);
> @@ -520,7 +543,7 @@ int drm_mode_create_lease_ioctl(struct drm_device *de=
v,
>  		/* fill and validate the object idr */
>  		ret =3D fill_object_idr(dev, lessor_priv, &leases,
>  				      object_count, object_ids);
> -		kfree(object_ids);
> +		kvfree(object_ids);
>  		if (ret) {
>  			drm_dbg_lease(dev, "lease object lookup failed: %i\n", ret);
>  			idr_destroy(&leases);
>=20
>=20
> base-commit: 24a19b953e2a3d0ea5a8c4951a0ab8f32720c907
> --=20
> This is an AI-generated patch subject to moderation.
> Reply with '#syz upstream' to Sign-off the patch as a human author
> and send it to the upstream kernel mailing lists.
> Reply with '#syz reject' to reject it ('#syz unreject' to undo).
>=20
> See https://goo.gle/syzbot-ai-patches for information about AI-generated =
patches.
> You can comment on the patch as usual, syzbot will try to address
> the comments and send a new version of the patch if necessary.
> syzbot engineers can be reached at syzkaller@googlegroups.com.
