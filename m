Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797603758;
	b=kM8ZboVJFL+cvkkwxrNpSyvy1dR6cCQUg3DZO3dQB2uK0x7coKKL2Jmneu279/Sl2VEU
	 l4EiCu2zMJnGCi8F/NVb14+39M08pacs+ADAyIdP5RxwdUj4mRCXAgb7r85dVszzojw+D
	 3M4euB4MCnl67xGGxvdnvpvrPYHC/5cy5q6/Qc4BbFkGPgE4t1CnMNsiGHBLxuO2b27R8
	 XR+4ZDHAkWXAYLYe/t9lCR+nn0ngM9xMCtXzxx4RAjnPvQcvGxxSzZEQRAXqU33Z+V3Xo
	 pdS/WepJnJatCG6Dwhup+Um9ZJyoX2DDhBxZJHTaPbCNgzCoF3aWgg9q8wiSFwYjtPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797603758;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=MrXBDHeYxavUHwxMAzpXjzDVqcvhnS2VVJu7RF3nEDg=;
	b=VSpiNADGtjhHkD6y47H8MOhg9IgZ+iBICK8i8BIxCltEHZ7uJBz18HeKrlEJinWEeuzi
	 52CCht98beVIyvrf3kIyKFMzTG2f/r8pCsXiZ34rqscA2ViKbBB7mBtnZrpHvPLYMaoqk
	 n2QF95MNOXbq7ekX/Bs44WBJZb8PW4krbsiv+893Rg4hdCwjj88ekCukpVmDedVm5WvEC
	 rovwrkULcKt+ZnHgcUryAAWS2LlN22+1wKV4wKBsyo6JWPov9Z2I0U+mRZj+CnpI1zRxk
	 gfRDi4KsBJpwJ4cWIb080RYPsmN9QxoQrJkt5Vde2Th80jtkH67z/0DSt1d9aqDTADA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HDJO+SYm;
	arc=none smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 761FD606A336
	for <syzbot@lists.linux.dev>; Fri, 18 Dec 2026 14:22:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 761FD606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HDJO+SYm
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c5678b92ac1so295174266b.0
        for <syzbot@lists.linux.dev>; Fri, 18 Dec 2026 06:22:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797603757; x=1798208557; darn=lists.linux.dev;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=MrXBDHeYxavUHwxMAzpXjzDVqcvhnS2VVJu7RF3nEDg=;
        b=HDJO+SYmo7idnPjrhWst9es9noDl22hhQIcypHydjvXWSbSs+2sVOzd4qxFD8Q2cGZ
         aRA5k2fDEB2EcaL3LaE4tkqbOHApG6yrJ7tUhd8wJqvvme2SD1DTEe7+9mTqXW4Sh6Vr
         IqqXJTy0JdS3UVAYI0zP/YyXDnVcQrqB06iQMk0mEQBanyYgyuOC3oaVp+9SSZmajohO
         KpZ803DWHDN3zJeMXvxGE8yLBvq1W7t9qbYyT9kt2W6+PKHe9qzKXyMQoGr3O8L3EUDY
         eGnkUhIv26iEeyh25NWHfGnm89n2k0LlINejk6Y+hB/uClkPz4cOY05Af9XrL/+R8pF3
         LrIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797603757; x=1798208557;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=MrXBDHeYxavUHwxMAzpXjzDVqcvhnS2VVJu7RF3nEDg=;
        b=FXeZGW4BzpuXVqJOgr0YVS9TnQfJLm20bvuBXxU+q4PAH8GNSJ6uU6f6wjHZBzcBPR
         krCh8BypivLUl3umP1Ps/6+4kXXTQp5bgxz6uTUuo6/e5kHOxFepR8qk8LJVQv6G7Z/w
         68iEjLxmtHMsW2eXwIjRyA7VeCMBa26dG2lvRBWl20fgIrIRywoa/qSdDynrVzXGiT5/
         Ce2uwDpMCb34elBeps1lTjo7UuY2KVlaS2NhoW+Yejj+4Pmb6umR2WWR9sLCgVHcUU5i
         P0dUqvl9iFurhM6BmJ619VBO6B5deHvNMf/u0D0kSs7sL7KFMygKa1bMah7wJ0kfPkX7
         ULgQ==
X-Forwarded-Encrypted: i=1; AL+hErFPix8TJZiEcbBZGvoQIut/8C1UmpG2IzSxbl2pQ4ab6TLkvPlyytGPW6qVGaat81o7DzsPtmE=@lists.linux.dev
X-Gm-Message-State: AB4q+uGUMxMwQAZJdJqmTAqpFcg2zOwhbwFTwrphQvrz0CCr1Y4lyk4M
	w0b5Ze/DzrBGEepqJkQxb5sG7+xjNZlMht15unkJ3GrGcCvBaJVQiyus
X-Gm-Gg: AZFdTZcEt2ObC7+7jgHPYmqJqWwGz2vAqu1wWgIGDydczjDZDC8geS1WHx6EafNMYWv
	aa8FyEY0U+2K13z2OGEi7QBFZ7b4GQhOTNaVF2XPZWKkAYHWoMlmj1KmslN3Au9OPkYwaQthxTJ
	ENBHKrv69VATXCJbijvFqjSdwkyrWImB+2DiI+7ZWwuVSmecta0K5iQsc1icXFxr9NebJ/PfJSq
	BViDailNOyuOCiwgjZ7kLbJglNHwKlBVfpBjzwRcHjhKV/075dgVFbfAhu7YfToJe+zu/84uwqc
	77Wk/azdrybjg3GpBWKLjc4OfPNlIYlA1qyAskzXe2XWWEMgw1BJkj1Nokwy6g1Vt2w5a/+J9+n
	l9in8CsbnZ7L96jggTutjGtND68GxjS6suHQP3fs2T8wHuVAx+XNj8ZRVFB0ysdoUrL5Zjk2G4H
	KUec6jHagDrR0QqpUj2XtM5A3Jv/jbxQpAEsHzdvcz5fy/kiZJJJBse6vvdO3EfNXiS+yp01lqA
	rNGRHVLuxOrz2qdjrHa0fC8pAQ5y8QZAq/HOKt4JyRCK1DmZ/QIM1U1CaPgxYIdNGfxkELSVRNs
	pzAxurv3glVrcwLpo3hlXEtO0fmUcccBk1Cf1mubg4vk8C6pumNKnfkbhBU1h4c2d5qzRO27zNJ
	3ws6vdg==
X-Received: by 2002:a17:907:2d91:b0:c55:854c:3742 with SMTP id a640c23a62f3a-c56a3700bc2mr392972266b.22.1797603756605;
        Fri, 18 Dec 2026 06:22:36 -0800 (PST)
Received: from localhost ([188.146.170.172])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c567078191fsm269713666b.0.2026.12.18.06.22.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 06:22:36 -0800 (PST)
Date: Fri, 18 Dec 2026 15:22:34 +0100
From: Bart Chronowski <immersa.bartosz.chronowski@gmail.com>
To: syzbot <syzbot@kernel.org>
Cc: syzkaller-upstream-moderation@googlegroups.com, syzbot@lists.linux.dev
Subject: Re: [PATCH RFC v3] drm/lease: Use kvmalloc and bound object_count in
 create lease ioctl
Message-ID: <u5b5oyykzcd4uqisucke7weccmxp7bw5brgq63fbn7hpz37gvi@ziwwd7nbvhu7>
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

V3 correctly distinguishes the original allocation from the later warning
trace. The 1024-object limit rejects the reported request before either
allocation, so drop the allocator changes requested in the v1 review.

With that limit, the ID array is at most 4096 bytes. On a 4 KiB kernel,
kvmalloc() does not fall back to vmalloc() for an allocation of that
size or less. Switching to vmemdup_array_user() also drops the
__GFP_NOWARN used by memdup_array_user(). A valid lease can name at
most 96 distinct objects today, so its pointer array fits in a page too.

Required changes:
- Code: In drm_mode_create_lease_ioctl(), check cl->object_count against
  DRM_MAX_LEASE_OBJECTS once, after validating the flags and before
  drm_file_get_master(). Return -EINVAL above 1024. Drop the separate
  INT_MAX check since 1024 fits in an int. Use memdup_array_user() for
  the IDs and kzalloc_objs() for the zeroed pointer array. Free both
  with kfree().

- Commit message: Use the title
  "drm/lease: Limit the number of objects in a lease request".
  Explain that rejecting the count before copying the IDs prevents the
  allocation warning. Drop the claim that the vmalloc fallback fixes it.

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
